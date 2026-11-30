import ContractForge
open ContractForge

-- 3.2.5.2/S1: The TCS will have the functionality to process received C4I messages and to prepare C4I messages for transmission.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  receivedMessages : List String
  deriving DecidableEq, Repr

structure Output where
  processedMessages : List String
  preparedMessages  : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.receivedMessages.Nodup
  post := fun i o => o.processedMessages = i.receivedMessages ∧
                     o.preparedMessages = i.receivedMessages

example : Spec.pre { receivedMessages := ["msg1", "msg2"] } ∧
          Spec.post { receivedMessages := ["msg1", "msg2"] }
                    { processedMessages := ["msg1", "msg2"], preparedMessages := ["msg1", "msg2"] } := by
  unfold Spec; decide
