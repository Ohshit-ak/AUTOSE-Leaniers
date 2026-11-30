import ContractForge
open ContractForge

-- 4.3.3.2d: If the release speed is calculated on board it shall ensure that the train will stop before reaching the danger point

-- L0 spec

structure Input where
  distanceToDangerPoint : Nat
  maxDecelerationRate   : Nat
  initialSpeed          : Nat
  deriving DecidableEq, Repr

structure Output where
  releaseSpeed : Nat
  shallStop    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.distanceToDangerPoint ∧ 0 < i.maxDecelerationRate ∧ 0 < i.initialSpeed
  post := fun i o => (o.shallStop = true ↔
    i.initialSpeed ≤ (i.distanceToDangerPoint * i.maxDecelerationRate) / 2) ∧
    (o.shallStop = false → o.releaseSpeed = i.initialSpeed)

example : Spec.pre { distanceToDangerPoint := 1000, maxDecelerationRate := 5, initialSpeed := 100 } ∧ Spec.post { distanceToDangerPoint := 1000, maxDecelerationRate := 5, initialSpeed := 100 } { releaseSpeed := 100, shallStop := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { releaseSpeed := x.initialSpeed,
    shallStop := decide (x.initialSpeed ≤ (x.distanceToDangerPoint * x.maxDecelerationRate) / 2) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
