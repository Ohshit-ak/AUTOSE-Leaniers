import ContractForge
open ContractForge

-- 12.2.1: 12.2.1 It should be possible to transfer text messages between ground and mobile(s) through the EIRENE system. (O)
-- compiles: True · rejects_bad_example: False · checked: False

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
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sender ≠ "" ∧ i.receiver ≠ "" ∧ i.content ≠ ""
  post := fun i o => o.success = true ↔
    (o.message = "Text message sent successfully." ∧
     (i.sender ≠ i.receiver →
      o.message = "Text message sent to mobile."))

example : Spec.pre { sender := "ground", receiver := "mobile1", content := "hello" } ∧ Spec.post { sender := "ground", receiver := "mobile1", content := "hello" } { success := false, message := "Text message sent successfully." } := by
  unfold Spec; decide
