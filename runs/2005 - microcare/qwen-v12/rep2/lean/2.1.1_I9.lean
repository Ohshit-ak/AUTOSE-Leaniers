import ContractForge
open ContractForge

-- 2.1.1/I9: The filed office will validate the claim form manually and through system,
-- compiles: True · rejects_bad_example: None · checked: False

structure ClaimForm where
  formNumber : String
  patientName : String
  amount : Nat
  deriving DecidableEq, Repr

structure Input where
  forms : List ClaimForm
  deriving DecidableEq, Repr

structure Output where
  validatedForms : List ClaimForm
  rejectedForms : List ClaimForm
  deriving DecidableEq, Repr

def ClaimFormValid (f : ClaimForm) : Bool :=
  f.formNumber ≠ "" ∧ f.patientName ≠ "" ∧ 0 < f.amount

def Spec : Contract Input Output where
  pre  := fun i => i.forms.Nodup
  post := fun i o => o.validatedForms.length + o.rejectedForms.length = i.forms.length ∧
                     ∀ f ∈ i.forms, f ∈ o.validatedForms ∨ f ∈ o.rejectedForms ∧
                     (f ∈ o.validatedForms ↔ ClaimFormValid f) ∧
                     (f ∈ o.rejectedForms ↔ ¬ClaimFormValid f)

example : Spec.pre { forms := [{ formNumber := "123", patientName := "Alice", amount := 500 },
                                { formNumber := "456", patientName := "Bob", amount := 700 }] } ∧
          Spec.post { forms := [{ formNumber := "123", patientName := "Alice", amount := 500 },
                                { formNumber := "456", patientName := "Bob", amount := 700 }] }
                    { validatedForms := [{ formNumber := "123", patientName := "Alice", amount := 500 },
                                         { formNumber := "456", patientName := "Bob", amount := 700 }],
                      rejectedForms := [] } := by
  unfold Spec; decide
