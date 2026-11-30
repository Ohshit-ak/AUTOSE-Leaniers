import ContractForge
open ContractForge

-- 3./I5: The VSP will send the collected claim forms monthly and send it to MSIU field office.

-- L0 spec

structure ClaimForm where
  formId : Nat
  date   : String
  deriving DecidableEq, Repr

structure Input where
  claims : List ClaimForm
  dateSent : String
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  dateSent  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claims.length > 0
  post := fun i o => o.processed = true ∧
                     o.dateSent = i.dateSent

example : Spec.pre { claims := [{ formId := 1, date := "2023-10-01" },
                                 { formId := 2, date := "2023-10-01" }],
                     dateSent := "2023-10-01" } ∧
          Spec.post { claims := [{ formId := 1, date := "2023-10-01" },
                                 { formId := 2, date := "2023-10-01" }],
                      dateSent := "2023-10-01" }
                    { processed := true, dateSent := "2023-10-01" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { processed := true,
    dateSent := x.dateSent }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
