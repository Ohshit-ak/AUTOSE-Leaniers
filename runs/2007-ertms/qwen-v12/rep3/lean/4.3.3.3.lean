import ContractForge
open ContractForge

-- 4.3.3.3: When the train is stationary or after a certain time (e.g. the time for "route releasing" of the overlap, the release speed calculation shall be based on the distance to the danger point (if calculated on-board). The condition for this change shall be defined for each target as infrastructure data.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  distanceToDangerPoint : Nat
  timeSinceStationary   : Nat
  releaseSpeedCondition  : Nat
  deriving DecidableEq, Repr

structure Output where
  releaseSpeed : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distanceToDangerPoint > 0 ∧ i.releaseSpeedCondition > 0
  post := fun i o => (o.releaseSpeed = 0 ↔ i.timeSinceStationary < i.releaseSpeedCondition) ∧
                     (o.releaseSpeed ≠ 0 ↔ i.timeSinceStationary ≥ i.releaseSpeedCondition ∧
                      o.releaseSpeed = i.distanceToDangerPoint)

example : Spec.pre { distanceToDangerPoint := 100, timeSinceStationary := 50, releaseSpeedCondition := 60 } ∧
          Spec.post { distanceToDangerPoint := 100, timeSinceStationary := 50, releaseSpeedCondition := 60 }
                    { releaseSpeed := 0 } := by
  unfold Spec; decide
