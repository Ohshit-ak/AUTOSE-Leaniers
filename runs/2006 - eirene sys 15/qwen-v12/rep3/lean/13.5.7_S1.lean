import ContractForge
open ContractForge

-- 13.5.7/S1: Confirmation messages shall be sent to a confirmation centre using a defined short code (see table 9-10), which shall be associated with the GSM network.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  confirmationCode : String
  deriving DecidableEq, Repr

structure Output where
  sentToCenter : Bool
  shortCode    : String
  network      : String
  deriving DecidableEq, Repr

-- A valid confirmation code is a string of length 4 containing only digits.
def ValidConfirmationCode (code : String) : Bool :=
  code.length = 4 ∧ code.toList.all Char.isDigit = true

def Spec : Contract Input Output where
  pre  := fun i => ValidConfirmationCode i.confirmationCode
  post := fun i o => o.sentToCenter = true ∧
                     o.shortCode = "1234" ∧
                     o.network = "GSM"

example : Spec.pre { confirmationCode := "1234" } ∧
          Spec.post { confirmationCode := "1234" }
                    { sentToCenter := true, shortCode := "1234", network := "GSM" } := by
  unfold Spec; decide
