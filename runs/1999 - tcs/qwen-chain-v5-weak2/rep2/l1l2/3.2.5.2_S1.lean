import ContractForge
open ContractForge

-- 3.2.5.2/S1: The TCS will have the functionality to process received C4I messages and to prepare C4I messages for transmission.

-- L0 spec

structure Input where
  c4iMessages : List String
  deriving DecidableEq, Repr

structure Output where
  processedMessages : List String
  preparedMessages  : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.c4iMessages.Nodup
  post := fun i o => o.processedMessages = i.c4iMessages ∧
                     o.preparedMessages.length = o.processedMessages.length ∧
                     o.preparedMessages.all (fun m => m.length > 0) ∧
                     o.preparedMessages.all (fun m => m.length < 100)

example : Spec.pre { c4iMessages := ["msg1", "msg2", "msg3"] } ∧
          Spec.post { c4iMessages := ["msg1", "msg2", "msg3"] }
                    { processedMessages := ["msg1", "msg2", "msg3"], preparedMessages := ["processed1", "processed2", "processed3"] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  processedMessages : List String
  deriving DecidableEq, Repr

def ProcessMessagesContract : Contract Input Mid where
  pre  := fun i => i.c4iMessages.Nodup
  post := fun i m => m.processedMessages = i.c4iMessages

def PrepareMessagesContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.preparedMessages.length = m.processedMessages.length ∧
                     o.preparedMessages.all (fun m => m.length > 0) ∧
                     o.preparedMessages.all (fun m => m.length < 100)
