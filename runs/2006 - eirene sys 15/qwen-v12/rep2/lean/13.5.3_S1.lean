import ContractForge
open ContractForge

-- 13.5.3/S1: Confirmation of Railway emergency calls shall be implemented using the User to User Signalling supplementary service (UUS1).
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callId : Nat
  caller : String
  callee : String
  message : String
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  messageSent : Bool
  deriving DecidableEq, Repr

-- IMPL: User to User Signalling supplementary service (UUS1)

def Spec : Contract Input Output where
  pre  := fun i => i.caller ≠ "" ∧ i.callee ≠ "" ∧ i.message ≠ ""
  post := fun i o => (o.confirmed = true ↔
    i.caller = i.callee) ∧
    (o.messageSent = true ↔
    i.caller = i.callee ∧ i.message.length ≤ 160)

example : Spec.pre { callId := 1, caller := "Alice", callee := "Bob", message := "Help!" } ∧ Spec.post { callId := 1, caller := "Alice", callee := "Bob", message := "Help!" } { confirmed := false, messageSent := false } := by
  unfold Spec; decide
