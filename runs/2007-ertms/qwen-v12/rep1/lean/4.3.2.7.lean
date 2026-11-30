import ContractForge
open ContractForge

-- 4.3.2.7: Where failure to apply the full service brake is detected the emergency brake shall stop the train in rear of the danger point.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  trainSpeed : Nat
  serviceBrakeApplied : Bool
  emergencyBrakeApplied : Bool
  dangerPoint : Nat
  stoppingPoint : Nat
  deriving DecidableEq, Repr

structure Output where
  trainStopped : Bool
  stoppingPoint : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.serviceBrakeApplied = false ∧ i.emergencyBrakeApplied = true
  post := fun i o => (o.trainStopped = true ↔
    i.trainSpeed ≤ i.dangerPoint - o.stoppingPoint) ∧
    (o.trainStopped = false → o.stoppingPoint = i.dangerPoint)

example : Spec.pre { trainSpeed := 100, serviceBrakeApplied := false,
                     emergencyBrakeApplied := true, dangerPoint := 500, stoppingPoint := 400 } ∧
          Spec.post { trainSpeed := 100, serviceBrakeApplied := false,
                      emergencyBrakeApplied := true, dangerPoint := 500, stoppingPoint := 400 }
                    { trainStopped := true, stoppingPoint := 400 } := by
  unfold Spec; decide
