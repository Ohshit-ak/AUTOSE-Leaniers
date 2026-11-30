import ContractForge
open ContractForge

-- 4.3.3.2d: If the release speed is calculated on board it shall ensure that the train will stop before reaching the danger point
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  releaseSpeed : Nat
  distanceToDangerPoint : Nat
  maxDeceleration : Nat
  deriving DecidableEq, Repr

structure Output where
  stopBeforeDanger : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.releaseSpeed ≥ 0 ∧ i.distanceToDangerPoint ≥ 0 ∧ i.maxDeceleration ≥ 0
  post := fun i o => o.stopBeforeDanger ↔
    (i.releaseSpeed * i.maxDeceleration ≥ i.distanceToDangerPoint)

example : Spec.pre { releaseSpeed := 10, distanceToDangerPoint := 150, maxDeceleration := 5 } ∧ Spec.post { releaseSpeed := 10, distanceToDangerPoint := 150, maxDeceleration := 5 } { stopBeforeDanger := false } := by
  unfold Spec; decide
