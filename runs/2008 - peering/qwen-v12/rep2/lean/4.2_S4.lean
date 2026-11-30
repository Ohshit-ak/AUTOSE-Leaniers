import ContractForge
open ContractForge

-- 4.2/S4: Messages can then be sent bi-directionally between the server and network elements.
-- compiles: True · rejects_bad_example: True · checked: True

structure Message where
  content : String
  deriving DecidableEq, Repr

structure Server where
  messagesSent : Nat
  messagesReceived : Nat
  deriving DecidableEq, Repr

structure NetworkElement where
  messagesSent : Nat
  messagesReceived : Nat
  deriving DecidableEq, Repr

structure Input where
  server : Server
  networkElement : NetworkElement
  message : Message
  deriving DecidableEq, Repr

structure Output where
  server : Server
  networkElement : NetworkElement
  message : Message
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.server.messagesSent = i.server.messagesSent + 1) ∧
                     (o.server.messagesReceived = i.server.messagesReceived + 1) ∧
                     (o.networkElement.messagesSent = i.networkElement.messagesSent + 1) ∧
                     (o.networkElement.messagesReceived = i.networkElement.messagesReceived + 1) ∧
                     o.message.content = i.message.content

example : Spec.pre { server := { messagesSent := 10, messagesReceived := 20 },
                     networkElement := { messagesSent := 5, messagesReceived := 15 },
                     message := { content := "Hello" } } ∧
          Spec.post { server := { messagesSent := 10, messagesReceived := 20 },
                      networkElement := { messagesSent := 5, messagesReceived := 15 },
                      message := { content := "Hello" } }
                    { server := { messagesSent := 11, messagesReceived := 21 },
                      networkElement := { messagesSent := 6, messagesReceived := 16 },
                      message := { content := "Hello" } } := by
  unfold Spec; decide
