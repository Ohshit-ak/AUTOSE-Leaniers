import ContractForge
open ContractForge

-- 13.5.6/S1: The user information contained in the confirmation message shall be: (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  confirmationMessage : String
  deriving DecidableEq, Repr

structure Output where
  information : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.confirmationMessage ≠ ""
  post := fun i o => o.information = i.confirmationMessage

example : Spec.pre { confirmationMessage := "Emergency call confirmed. Location: 123 Main St." } ∧
          Spec.post { confirmationMessage := "Emergency call confirmed. Location: 123 Main St." }
                    { information := "Emergency call confirmed. Location: 123 Main St." } := by
  unfold Spec; decide
