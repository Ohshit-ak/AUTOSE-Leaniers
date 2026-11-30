import ContractForge
open ContractForge

-- 11.3.12/S1: The result of the deregistration procedure shall be sent back to the mobile.

-- L0 spec

structure Mobile where
  message : String
  deriving DecidableEq, Repr

structure Input where
  mobileId : Nat
  outcome  : Bool
  deriving DecidableEq, Repr

structure Output where
  mobile : Mobile
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileId > 0
  post := fun i o => (o.success = true ↔
    o.mobile.message = s!"Deregistration of mobile {i.mobileId} was successful.") ∧
                     (o.success = false ↔
    o.mobile.message = s!"Deregistration of mobile {i.mobileId} failed.") ∧
                     (o.success = true ↔ i.outcome = true) ∧
                     (o.success = false ↔ i.outcome = false)

example : Spec.pre { mobileId := 1, outcome := true } ∧
          Spec.post { mobileId := 1, outcome := true } { mobile := { message := "Deregistration of mobile 1 was successful." }, success := true } := by
  unfold Spec; decide

example : Spec.pre { mobileId := 1, outcome := false } ∧
          Spec.post { mobileId := 1, outcome := false } { mobile := { message := "Deregistration of mobile 1 failed." }, success := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { mobile := { message := if x.outcome then "Deregistration of mobile {x.mobileId} was successful." else "Deregistration of mobile {x.mobileId} failed." },
    success := decide (x.outcome = true) }
