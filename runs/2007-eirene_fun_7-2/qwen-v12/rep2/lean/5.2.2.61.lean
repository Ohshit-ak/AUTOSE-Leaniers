import ContractForge
open ContractForge

-- 5.2.2.61: 5.2.2.61 For group or broadcast calls, a means to leave the call without terminating the call shall be provided. (M) Receive text messages
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callType : String
  messages : List String
  deriving DecidableEq, Repr

structure Output where
  callType : String
  leftCall : Bool
  messages : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType ∈ ["group", "broadcast"]
  post := fun i o => (o.callType = i.callType ∧
                      (o.leftCall = true ↔ i.callType = "group" ∨ i.callType = "broadcast") ∧
                      o.messages = i.messages)

example : Spec.pre { callType := "group", messages := ["msg1", "msg2"] } ∧
          Spec.post { callType := "group", messages := ["msg1", "msg2"] }
                    { callType := "group", leftCall := true, messages := ["msg1", "msg2"] } := by
  unfold Spec; decide
