import ContractForge
open ContractForge

-- 13.5.6/S1: The user information contained in the confirmation message shall be: (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  emergencyCallId : Nat
  userInformation : String
  deriving DecidableEq, Repr

structure Output where
  confirmationMessage : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userInformation ≠ ""
  post := fun i o => o.confirmationMessage = "Confirmation: Emergency call ID " ++ i.emergencyCallId.toString ++ ", " ++ i.userInformation

example : Spec.pre { emergencyCallId := 123, userInformation := "John Doe" } ∧
          Spec.post { emergencyCallId := 123, userInformation := "John Doe" }
                    { confirmationMessage := "Confirmation: Emergency call ID 123, John Doe" } := by
  unfold Spec; decide
