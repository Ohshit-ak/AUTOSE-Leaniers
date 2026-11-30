import ContractForge
open ContractForge

-- 12.2.1: 12.2.1 It should be possible to transfer text messages between ground and mobile(s) through the EIRENE system. (O)
-- compiles: True · rejects_bad_example: True · checked: True

structure TextMessage where
  sender  : String
  receiver: String
  content : String
  deriving DecidableEq, Repr

structure Input where
  sender  : String
  receiver: String
  content : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  sender  : String
  receiver: String
  content : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sender ≠ "" ∧ i.receiver ≠ "" ∧ i.content ≠ ""
  post := fun i o => o.success = true ∧
    (o.message = "Text message sent successfully." ∧
     i.sender = i.sender ∧
     i.receiver = i.receiver ∧
     i.content = i.content)

example : Spec.pre { sender := "ground", receiver := "mobile", content := "test message" } ∧
          Spec.post { sender := "ground", receiver := "mobile", content := "test message" }
                    { success := true, message := "Text message sent successfully.", sender := "ground", receiver := "mobile", content := "test message" } := by
  unfold Spec; decide
