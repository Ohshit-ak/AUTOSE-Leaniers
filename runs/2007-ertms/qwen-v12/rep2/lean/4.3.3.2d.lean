import ContractForge
open ContractForge

-- 4.3.3.2d: If the release speed is calculated on board it shall ensure that the train will stop before reaching the danger point
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  releaseSpeed : Nat
  distanceToDangerPoint : Nat
  trainDeceleration : Nat
  deriving DecidableEq, Repr

structure Output where
  stopBeforeDanger : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.releaseSpeed ∧ 0 < i.distanceToDangerPoint ∧ 0 < i.trainDeceleration
  post := fun i o => o.stopBeforeDanger ↔
    (i.distanceToDangerPoint ≤ (i.releaseSpeed * i.releaseSpeed) / (2 * i.trainDeceleration))

example : Spec.pre { releaseSpeed := 50, distanceToDangerPoint := 250, trainDeceleration := 10 } ∧ Spec.post { releaseSpeed := 50, distanceToDangerPoint := 250, trainDeceleration := 10 } { stopBeforeDanger := false } := by
  unfold Spec; decide
