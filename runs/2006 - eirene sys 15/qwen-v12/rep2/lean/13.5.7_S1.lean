import ContractForge
open ContractForge

-- 13.5.7/S1: Confirmation messages shall be sent to a confirmation centre using a defined short code (see table 9-10), which shall be associated with the GSM network.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  shortCode : String
  message   : String
  deriving DecidableEq, Repr

structure Output where
  sentToConfirmationCentre : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.shortCode = "112" ∧ i.message ≠ ""
  post := fun i o => o.sentToConfirmationCentre = true

example : Spec.pre { shortCode := "112", message := "Emergency call" } ∧
          Spec.post { shortCode := "112", message := "Emergency call" }
                    { sentToConfirmationCentre := true } := by
  unfold Spec; decide
