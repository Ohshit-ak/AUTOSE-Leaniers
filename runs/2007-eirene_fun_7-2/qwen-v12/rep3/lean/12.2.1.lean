import ContractForge
open ContractForge

-- 12.2.1: 12.2.1 It should be possible to transfer text messages between ground and mobile(s) through the EIRENE system. (O)
-- compiles: True · rejects_bad_example: True · checked: True

structure TextMessage where
  sender   : String
  receiver : String
  content  : String
  deriving DecidableEq, Repr

structure Input where
  sender   : String
  receiver : String
  content  : String
  deriving DecidableEq, Repr

structure Output where
  status  : String
  message : TextMessage
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sender ≠ "" ∧ i.receiver ≠ "" ∧ i.content ≠ ""
  post := fun i o => (o.status = "success" ↔
    o.message.sender = i.sender ∧ o.message.receiver = i.receiver ∧
    o.message.content = i.content)

example : Spec.pre { sender := "admin", receiver := "user", content := "hello" } ∧
          Spec.post { sender := "admin", receiver := "user", content := "hello" }
                     { status := "success", message := { sender := "admin", receiver := "user", content := "hello" } } := by
  unfold Spec; decide
