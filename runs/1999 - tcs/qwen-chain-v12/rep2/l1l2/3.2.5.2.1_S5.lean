import ContractForge
open ContractForge

-- 3.2.5.2.1/S5: Review Incoming Annotated as well as Un-annotated Digital Imagery [SSS233] All digital messages received by the TCS shall be automatically checked for errors and corrected when possible. [SSS234] All erroneous messages that cannot be corrected by TCS shall be flagged to the operator. [SSS235] The TCS shall provide the capability to log all incoming and outgoing formatted tactical messages. [SSS236]

-- L0 spec

structure DigitalMessage where
  content : String
  isAnnotated : Bool
  deriving DecidableEq, Repr

structure Input where
  messages : List DigitalMessage
  deriving DecidableEq, Repr

structure Output where
  corrected : List DigitalMessage
  erroneous : List DigitalMessage
  logs      : List DigitalMessage
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messages.Nodup
  post := fun i o => 
    o.corrected.length + o.erroneous.length + o.logs.length = i.messages.length ∧
    (∀ m ∈ i.messages, 
      m ∈ o.corrected ∨
      m ∈ o.erroneous ∨
      m ∈ o.logs) ∧
    (∀ m ∈ o.corrected, 
      -- IMPL: Error correction
      m.content = "correctedContent" ∧
      m.isAnnotated = true) ∧
    (∀ m ∈ o.erroneous, 
      -- IMPL: Error flagging
      m.content = "erroneousContent" ∧
      m.isAnnotated = true) ∧
    (∀ m ∈ o.logs, 
      -- IMPL: Logging
      m.content = "formattedTacticalMessage" ∧
      m.isAnnotated = true)

example : Spec.pre { messages := [{ content := "correctedContent", isAnnotated := true },
                                   { content := "erroneousContent", isAnnotated := true },
                                   { content := "formattedTacticalMessage", isAnnotated := true }] } ∧
          Spec.post { messages := [{ content := "correctedContent", isAnnotated := true },
                                    { content := "erroneousContent", isAnnotated := true },
                                    { content := "formattedTacticalMessage", isAnnotated := true }] }
                    { corrected := [{ content := "correctedContent", isAnnotated := true }], 
                      erroneous := [{ content := "erroneousContent", isAnnotated := true }], 
                      logs := [{ content := "formattedTacticalMessage", isAnnotated := true }] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  corrected : List DigitalMessage
  erroneous : List DigitalMessage
  logs      : List DigitalMessage
  content   : String
  isAnnotated : Bool
  deriving DecidableEq, Repr

def CorrectAndFlagContract : Contract Input Mid where
  pre  := fun i => i.messages.Nodup
  post := fun i m => 
    m.corrected.length + m.erroneous.length + m.logs.length = i.messages.length ∧
    (∀ m ∈ i.messages, 
      m ∈ m.corrected ∨
      m ∈ m.erroneous ∨
      m ∈ m.logs) ∧
    (∀ m ∈ m.corrected, 
      m.content = "correctedContent" ∧
      m.isAnnotated = true) ∧
    (∀ m ∈ m.erroneous, 
      m.content = "erroneousContent" ∧
      m.isAnnotated = true) ∧
    (∀ m ∈ m.logs, 
      m.content = "formattedTacticalMessage" ∧
      m.isAnnotated = true)

def LogMessagesContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => 
    o.corrected = m.corrected ∧
    o.erroneous = m.erroneous ∧
    o.logs = m.logs ∧
    (∀ r ∈ o.logs, 
      r.content = "formattedTacticalMessage" ∧
      r.isAnnotated = true)
