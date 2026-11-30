import ContractForge
open ContractForge

-- 4.2.4.1/I4: Performance. Overall performance of the Gemini telescope is defined as the percentage of viewable time during which exposures have been taken (i.e. sum of all exposure times over available time for exposures). To improve this performance, all possible concurrencies in system operation should be used. Best use of concurrency occurs when using the Sequencer.

-- L0 spec

structure Input where
  totalAvailableTime : Nat
  totalExposureTime  : Nat
  usingSequencer     : Bool
  deriving DecidableEq, Repr

structure Output where
  performance : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.totalAvailableTime
  post := fun i o => (o.performance = (i.totalExposureTime * 100) / i.totalAvailableTime) ↔ i.usingSequencer

example : Spec.pre { totalAvailableTime := 1000, totalExposureTime := 800, usingSequencer := true } ∧ Spec.post { totalAvailableTime := 1000, totalExposureTime := 800, usingSequencer := true } { performance := 80 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { performance := if x.usingSequencer then (x.totalExposureTime * 100) / x.totalAvailableTime else 0 }
