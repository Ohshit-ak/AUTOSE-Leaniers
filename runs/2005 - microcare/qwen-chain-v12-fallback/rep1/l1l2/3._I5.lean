import ContractForge
open ContractForge

-- 3./I5: The VSP will send the collected claim forms monthly and send it to MSIU field office.

-- L0 spec

structure ClaimForm where
  formNumber : Nat
  patientName : String
  dateOfService : String
  amount : Nat
  deriving DecidableEq, Repr

structure Input where
  forms : List ClaimForm
  month : Nat
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  month : Nat
  forms : List ClaimForm
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.forms.Nodup
  post := fun i o => (o.accepted = true ↔ 1 ≤ i.month ∧ i.month ≤ 12) ∧
                     (o.accepted = false → o.month = i.month) ∧
                     o.forms = i.forms

example : Spec.pre { forms := [{ formNumber := 1, patientName := "John Doe", dateOfService := "2023-01-01", amount := 100 }], month := 1 } ∧
          Spec.post { forms := [{ formNumber := 1, patientName := "John Doe", dateOfService := "2023-01-01", amount := 100 }], month := 1 }
                    { accepted := true, month := 1, forms := [{ formNumber := 1, patientName := "John Doe", dateOfService := "2023-01-01", amount := 100 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (1 ≤ x.month ∧ x.month ≤ 12),
    month := if 1 ≤ x.month ∧ x.month ≤ 12 then x.month else x.month,
    forms := x.forms }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
