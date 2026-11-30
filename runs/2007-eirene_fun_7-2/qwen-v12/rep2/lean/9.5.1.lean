import ContractForge
open ContractForge

-- 9.5.1: 9.5.1 Authorised users within the EIRENE network shall be able to receive calls from calling parties outside the EIRENE network. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callerNumber : String
  callerNetwork : String
  receiverNumber : String
  receiverNetwork : String
  authorised : Bool
  deriving DecidableEq, Repr

structure Output where
  callAccepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorised = true
  post := fun i o => (o.callAccepted = true ↔
    i.callerNetwork ≠ i.receiverNetwork ∧
    (i.callerNetwork = "external" ∧ i.receiverNetwork = "EIRENE" → o.callAccepted = false) ∧
    (i.callerNetwork = "external" ∧ i.receiverNetwork ≠ "EIRENE" → o.callAccepted = true))

example : Spec.pre { callerNumber := "1234567890", callerNetwork := "", receiverNumber := "0987654321", receiverNetwork := "EIRENE", authorised := true } ∧ Spec.post { callerNumber := "1234567890", callerNetwork := "", receiverNumber := "0987654321", receiverNetwork := "EIRENE", authorised := true } { callAccepted := true } := by
  unfold Spec; decide
