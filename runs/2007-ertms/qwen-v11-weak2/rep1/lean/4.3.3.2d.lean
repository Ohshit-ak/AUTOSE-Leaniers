import ContractForge
open ContractForge

-- 4.3.3.2d: If the release speed is calculated on board it shall ensure that the train will stop before reaching the danger point
-- compiles: True · rejects_bad_example: True · checked: True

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
