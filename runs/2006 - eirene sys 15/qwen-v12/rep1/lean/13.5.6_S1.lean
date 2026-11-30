import ContractForge
open ContractForge

-- 13.5.6/S1: The user information contained in the confirmation message shall be: (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  emergencyCallId : String
  userInformation : String
  deriving DecidableEq, Repr

structure Output where
  confirmationMessage : String
  userInformationConfirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userInformation ≠ ""
  post := fun i o => o.userInformationConfirmed = true ∧
                     (o.confirmationMessage = "Emergency call confirmed: " ++ i.userInformation)

example : Spec.pre { emergencyCallId := "EC123", userInformation := "John Doe" } ∧
          Spec.post { emergencyCallId := "EC123", userInformation := "John Doe" }
                    { confirmationMessage := "Emergency call confirmed: John Doe", userInformationConfirmed := true } := by
  unfold Spec; decide
