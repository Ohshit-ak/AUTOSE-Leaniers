import ContractForge
open ContractForge

-- 5.2.2.62: 5.2.2.62 The Cab radio system shall be able to receive incoming text messages (see section 12 for details). (M) Enter/leave shunting mode
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  shuntingMode : Bool
  messageCount : Nat
  messages     : List String
  deriving DecidableEq, Repr

structure Output where
  shuntingMode : Bool
  messageCount : Nat
  messages     : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messageCount < 5
  post := fun i o => o.shuntingMode = i.shuntingMode ∧
                     o.messageCount = i.messageCount + 1 ∧
                     o.messages = i.messages ++ ["Incoming text message"]

example : Spec.pre { shuntingMode := false, messageCount := 4, messages := ["msg1", "msg2"] } ∧
          Spec.post { shuntingMode := false, messageCount := 4, messages := ["msg1", "msg2"] }
                    { shuntingMode := false, messageCount := 5, messages := ["msg1", "msg2", "Incoming text message"] } := by
  unfold Spec; decide
