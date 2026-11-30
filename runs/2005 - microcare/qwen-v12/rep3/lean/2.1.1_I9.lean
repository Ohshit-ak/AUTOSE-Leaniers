import ContractForge
open ContractForge

-- 2.1.1/I9: The filed office will validate the claim form manually and through system,
-- compiles: False · rejects_bad_example: None · checked: False

structure ClaimForm where
  formNumber : String
  patientName : String
  diagnosis : String
  amount : Nat
  deriving DecidableEq, Repr

structure Input where
  forms : List ClaimForm
  deriving DecidableEq, Repr

structure Output where
  validatedForms : List ClaimForm
  rejectedForms : List ClaimForm
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.forms.Nodup
  post := fun i o => o.validatedForms.length + o.rejectedForms.length = i.forms.length ∧
                     ∀ f ∈ i.forms, f ∈ o.validatedForms ∨ f ∈ o.rejectedForms ∧
                     (f ∈ o.validatedForms ↔
                       ClaimForm.formNumber f ≠ "" ∧
                       ClaimForm.patientName f ≠ "" ∧
                       ClaimForm.diagnosis f ≠ "" ∧
                       0 < ClaimForm.amount f)

example : Spec.pre { forms := [{ formNumber := "123", patientName := "Alice", diagnosis := "Flu", amount := 500 },
                               { formNumber := "456", patientName := "Bob", diagnosis := "Cold", amount := 300 }] } ∧
          Spec.post { forms := [{ formNumber := "123", patientName := "Alice", diagnosis := "Flu", amount := 500 },
                                 { formNumber := "456", patientName := "Bob", diagnosis := "Cold", amount := 300 }] }
                    { validatedForms := [{ formNumber := "123", patientName := "Alice", diagnosis := "Flu", amount := 500 }],
                      rejectedForms := [{ formNumber := "456", patientName := "Bob", diagnosis := "Cold", amount := 300 }] } := by
  unfold Spec; decide
