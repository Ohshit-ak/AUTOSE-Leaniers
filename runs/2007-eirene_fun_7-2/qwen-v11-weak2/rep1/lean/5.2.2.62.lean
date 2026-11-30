import ContractForge
open ContractForge

-- 5.2.2.62: 5.2.2.62 The Cab radio system shall be able to receive incoming text messages (see section 12 for details). (M) Enter/leave shunting mode
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  shuntingMode : Bool
  messages     : List String
  deriving DecidableEq, Repr

structure Output where
  shuntingMode : Bool
  messages     : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.shuntingMode = false
  post := fun i o => o.shuntingMode = true ∧
                     o.messages = i.messages

example : Spec.pre { shuntingMode := false, messages := ["msg1", "msg2"] } ∧
          Spec.post { shuntingMode := false, messages := ["msg1", "msg2"] }
                    { shuntingMode := true, messages := ["msg1", "msg2"] } := by
  unfold Spec; decide
