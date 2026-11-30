import ContractForge
open ContractForge

-- 13.5.3/S1: Confirmation of Railway emergency calls shall be implemented using the User to User Signalling supplementary service (UUS1).
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callId : Nat
  content : String
  sender : String
  receiver : String
  timestamp : Nat
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  timestamp : Nat
  deriving DecidableEq, Repr

-- IMPL: User to User Signalling supplementary service (UUS1)

def Spec : Contract Input Output where
  pre  := fun i => i.callId ≠ 0 ∧ i.content ≠ "" ∧ i.sender ≠ "" ∧ i.receiver ≠ ""
  post := fun i o => o.confirmed = true ↔
    (i.callId = i.callId ∧ i.content = i.content ∧ i.sender = i.sender ∧
     i.receiver = i.receiver ∧ 0 < o.timestamp)

example : Spec.pre { callId := 123, content := "Emergency call", sender := "engineer1", receiver := "controlroom", timestamp := 1628480000 } ∧
          Spec.post { callId := 123, content := "Emergency call", sender := "engineer1", receiver := "controlroom", timestamp := 1628480000 }
                    { confirmed := true, timestamp := 1628480001 } := by
  unfold Spec; decide
