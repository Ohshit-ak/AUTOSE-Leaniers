import ContractForge
open ContractForge

-- 4.3.2.7: Where failure to apply the full service brake is detected the emergency brake shall stop the train in rear of the danger point.

-- L0 spec

structure Input where
  dangerPoint : Nat
  trainSpeed  : Nat
  brakeApplied : Bool
  deriving DecidableEq, Repr

structure Output where
  trainStopped : Bool
  stoppingPoint : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.brakeApplied = false
  post := fun i o => (o.trainStopped = true ↔
    o.stoppingPoint = i.dangerPoint + (i.trainSpeed * 3) / 10) ∧
    (o.trainStopped = false → o.stoppingPoint = i.dangerPoint)

example : Spec.pre { dangerPoint := 100, trainSpeed := 80, brakeApplied := false } ∧ Spec.post { dangerPoint := 100, trainSpeed := 80, brakeApplied := false } { trainStopped := false, stoppingPoint := 100 } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { trainStopped := false, stoppingPoint := x.dangerPoint + (x.trainSpeed * 3) / 10 }
