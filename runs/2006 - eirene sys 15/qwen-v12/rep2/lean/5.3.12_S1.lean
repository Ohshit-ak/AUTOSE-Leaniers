import ContractForge
open ContractForge

-- 5.3.12/S1: The Cab radio shall be able to receive, display and store incoming short (SMS) text messages (see section 12).
-- compiles: True · rejects_bad_example: None · checked: True

structure Message where
  text : String
  sender : String
  deriving DecidableEq, Repr

structure Input where
  messages : List Message
  deriving DecidableEq, Repr

structure Output where
  messages : List Message
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messages.length < 100 ∧
                   ∀ m ∈ i.messages, Message.sender m ≠ "" ∧ Message.text m ≠ ""
  post := fun i o => o.messages.length = i.messages.length ∧
                     ∀ m ∈ o.messages, Message.sender m ≠ "" ∧ Message.text m ≠ ""

example : Spec.pre { messages := [{ text := "hello", sender := "123" },
                                   { text := "world", sender := "456" }] } ∧
          Spec.post { messages := [{ text := "hello", sender := "123" },
                                    { text := "world", sender := "456" }] }
                    { messages := [{ text := "hello", sender := "123" },
                                   { text := "world", sender := "456" }] } := by
  unfold Spec; decide
