import ContractForge
open ContractForge

-- 4.3.3.3: When the train is stationary or after a certain time (e.g. the time for "route releasing" of the overlap, the release speed calculation shall be based on the distance to the danger point (if calculated on-board). The condition for this change shall be defined for each target as infrastructure data.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  distanceToDangerPoint : Nat
  timeSinceStationary   : Nat
  releaseSpeedThreshold : Nat
  deriving DecidableEq, Repr

structure Output where
  releaseSpeed : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distanceToDangerPoint = 0 ∨ i.timeSinceStationary ≥ i.releaseSpeedThreshold
  post := fun i o => (o.releaseSpeed = 0 ↔ i.distanceToDangerPoint = 0) ∧
                     (o.releaseSpeed = 0 ↔ i.timeSinceStationary ≥ i.releaseSpeedThreshold) ∧
                     (o.releaseSpeed ≠ 0 → o.releaseSpeed = i.distanceToDangerPoint)

example : Spec.pre { distanceToDangerPoint := 0, timeSinceStationary := 120, releaseSpeedThreshold := 100 } ∧
          Spec.post { distanceToDangerPoint := 0, timeSinceStationary := 120, releaseSpeedThreshold := 100 }
                    { releaseSpeed := 0 } := by
  unfold Spec; decide
