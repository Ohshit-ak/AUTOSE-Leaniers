import ContractForge
open ContractForge

-- 12.2.1: 12.2.1 It should be possible to transfer text messages between ground and mobile(s) through the EIRENE system. (O)

-- L0 spec

structure Input where
  groundMessage : String
  mobileNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  sentMessages : List String
  failedNumbers : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.groundMessage ≠ "" ∧ i.mobileNumbers.Nodup
  post := fun i o => 
    (o.sentMessages.length = i.mobileNumbers.length ∧
     ∀ n ∈ i.mobileNumbers, o.sentMessages.contains n ↔ n.isInt) ∧
    (o.failedNumbers.length = i.mobileNumbers.length - o.sentMessages.length ∧
     ∀ n ∈ i.mobileNumbers, o.failedNumbers.contains n ↔ n.isNat)

example : Spec.pre { groundMessage := "Hello", mobileNumbers := [] } ∧ Spec.post { groundMessage := "Hello", mobileNumbers := [] } { sentMessages := [], failedNumbers := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  sentMessages : List String
  failedNumbers : List String
  deriving DecidableEq, Repr

def SendMessagesContract : Contract Input Mid where
  pre  := fun i => i.groundMessage ≠ "" ∧ i.mobileNumbers.Nodup
  post := fun i m => 
    (m.sentMessages.length = i.mobileNumbers.length ∧
     ∀ n ∈ i.mobileNumbers, m.sentMessages.contains n ↔ n.isInt) ∧
    (m.failedNumbers.length = 0 ∧
     ∀ n ∈ i.mobileNumbers, m.failedNumbers.contains n ↔ n.isNat)

def ProcessFailuresContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => 
    (o.sentMessages.length = m.sentMessages.length ∧
     ∀ n ∈ m.sentMessages, o.sentMessages.contains n) ∧
    (o.failedNumbers.length = m.failedNumbers.length ∧
     ∀ n ∈ m.failedNumbers, o.failedNumbers.contains n)
