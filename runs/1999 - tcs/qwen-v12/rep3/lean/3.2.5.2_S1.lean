import ContractForge
open ContractForge

-- 3.2.5.2/S1: The TCS will have the functionality to process received C4I messages and to prepare C4I messages for transmission.
-- compiles: True · rejects_bad_example: None · checked: True

structure C4IMessage where
  content : String
  deriving DecidableEq, Repr

structure Input where
  receivedMessages : List C4IMessage
  deriving DecidableEq, Repr

structure Output where
  processedMessages : List C4IMessage
  preparedMessages  : List C4IMessage
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.receivedMessages.Nodup
  post := fun i o => o.processedMessages = i.receivedMessages ∧
                     o.preparedMessages.Nodup

example : Spec.pre { receivedMessages := [{ content := "msg1" }, { content := "msg2" }] } ∧
          Spec.post { receivedMessages := [{ content := "msg1" }, { content := "msg2" }] }
                     { processedMessages := [{ content := "msg1" }, { content := "msg2" }],
                       preparedMessages := [{ content := "msg3" }, { content := "msg4" }] } := by
  unfold Spec; decide
