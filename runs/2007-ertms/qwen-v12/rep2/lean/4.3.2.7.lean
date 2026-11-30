import ContractForge
open ContractForge

-- 4.3.2.7: Where failure to apply the full service brake is detected the emergency brake shall stop the train in rear of the danger point.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  currentSpeed : Nat
  dangerPoint  : Nat
  brakeApplied : Bool
  deriving DecidableEq, Repr

structure Output where
  stopped : Bool
  stoppingPoint : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.brakeApplied = false
  post := fun i o => (o.stopped = true ↔
    i.currentSpeed ≤ i.dangerPoint - i.dangerPoint / 2) ∧
                     (o.stopped = false →
                      o.stoppingPoint = i.dangerPoint - (i.currentSpeed * 2) / 3)

example : Spec.pre { currentSpeed := 0, dangerPoint := 100, brakeApplied := false } ∧ Spec.post { currentSpeed := 0, dangerPoint := 100, brakeApplied := false } { stopped := true, stoppingPoint := 80 } := by
  unfold Spec; decide
