import ContractForge
open ContractForge

-- 14.2.11: 14.2.11 It shall be possible for any member of the shunting group (including a driver) to transmit a shunting emergency call to all shunting groups in the area. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure ShuntingCall where
  sender : String
  message : String
  deriving DecidableEq, Repr

structure Input where
  sender : String
  message : String
  deriving DecidableEq, Repr

structure Output where
  sender : String
  message : String
  recipients : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sender ≠ ""
  post := fun i o => o.sender = i.sender ∧
                     o.message = i.message ∧
                     o.recipients.length > 0 ∧
                     (∀ r ∈ o.recipients, r ≠ i.sender)

example : Spec.pre { sender := "driver", message := "Emergency call" } ∧
          Spec.post { sender := "driver", message := "Emergency call" }
                     { sender := "driver", message := "Emergency call", recipients := ["group1", "group2"] } := by
  unfold Spec; decide
