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

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { sentMessages := x.mobileNumbers.filter (·.isInt),
    failedNumbers := x.mobileNumbers.filter (·.isNat) }
