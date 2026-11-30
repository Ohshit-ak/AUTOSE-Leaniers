import ContractForge
open ContractForge

-- 13.4.3: 13.4.3 The confirmation message shall commence at the end of the call or if the radio moves out of the call area. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  ended : Bool
  deriving DecidableEq, Repr

structure Input where
  radioInCallArea : Bool
  call           : Call
  deriving DecidableEq, Repr

structure Output where
  confirmationMessage : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.call.ended = true ∨ i.radioInCallArea = false
  post := fun i o => o.confirmationMessage ≠ "" ∧
                     (o.confirmationMessage = "Confirmation message at the end of the call" ↔ i.call.ended = true) ∧
                     (o.confirmationMessage = "Confirmation message when radio moves out of call area" ↔ i.call.ended = false ∧ i.radioInCallArea = false)

example : Spec.pre { radioInCallArea := false, call := { ended := true } } ∧ Spec.post { radioInCallArea := false, call := { ended := true } } { confirmationMessage := "Confirmation message at the end of the call" } := by
  unfold Spec; decide
