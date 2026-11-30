import ContractForge
open ContractForge

-- 3.2.5.2/S1: The TCS will have the functionality to process received C4I messages and to prepare C4I messages for transmission.

-- L0 spec

structure C4IMessage where
  content : String
  deriving DecidableEq, Repr

structure Input where
  receivedMessages : List C4IMessage
  deriving DecidableEq, Repr

structure Output where
  processedMessages : List C4IMessage
  transmittedMessages : List C4IMessage
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.receivedMessages.Nodup
  post := fun i o => 
    o.processedMessages.length = i.receivedMessages.length ∧
    o.transmittedMessages.length = o.processedMessages.length ∧
    (∀ m ∈ i.receivedMessages, ∃ p ∈ o.processedMessages, m.content = p.content) ∧
    (∀ p ∈ o.processedMessages, ∃ t ∈ o.transmittedMessages, p.content = t.content)

example : Spec.pre { receivedMessages := [{ content := "msg1" }, { content := "msg2" }] } ∧
          Spec.post { receivedMessages := [{ content := "msg1" }, { content := "msg2" }] }
                    { processedMessages := [{ content := "msg1" }, { content := "msg2" }],
                      transmittedMessages := [{ content := "msg1" }, { content := "msg2" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  processedMessages : List C4IMessage
  content : String
  deriving DecidableEq, Repr

def ProcessMessagesContract : Contract Input Mid where
  pre  := fun i => i.receivedMessages.Nodup
  post := fun i m => m.processedMessages.length = i.receivedMessages.length ∧
                     (∀ m ∈ i.receivedMessages, ∃ p ∈ m.processedMessages, m.content = p.content)

def TransmitMessagesContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.processedMessages.length = m.processedMessages.length ∧
                     o.transmittedMessages.length = o.processedMessages.length ∧
                     (∀ p ∈ m.processedMessages, ∃ t ∈ o.transmittedMessages, p.content = t.content)
