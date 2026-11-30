import ContractForge
open ContractForge

-- 4.3.2.7: Where failure to apply the full service brake is detected the emergency brake shall stop the train in rear of the danger point.

-- L0 spec

structure Input where
  currentSpeed : Nat
  targetSpeed  : Nat
  brakeApplied : Bool
  dangerPoint  : Nat
  emergencyBrakeApplied : Bool
  deriving DecidableEq, Repr

structure Output where
  stopped : Bool
  stoppingPoint : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.brakeApplied = false
  post := fun i o => (o.stopped = true ↔
    i.brakeApplied = true ∧ i.currentSpeed ≤ i.dangerPoint) ∧
                     (o.stopped = false →
                      o.stoppingPoint = i.dangerPoint + 1 - (i.currentSpeed - i.targetSpeed)) ∧
                     (i.emergencyBrakeApplied = true →
                      o.stopped = false)

example : Spec.pre { currentSpeed := 50, targetSpeed := 60, brakeApplied := false, dangerPoint := 100, emergencyBrakeApplied := true } ∧ Spec.post { currentSpeed := 50, targetSpeed := 60, brakeApplied := false, dangerPoint := 100, emergencyBrakeApplied := true } { stopped := false, stoppingPoint := 101 } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  stopped : Bool
  stoppingPoint : Nat
  deriving DecidableEq, Repr

def ComputeStoppingPointContract : Contract Input Mid where
  pre  := fun i => i.brakeApplied = false
  post := fun i m => m.stopped = true ↔
                     (i.brakeApplied = true ∧ i.currentSpeed ≤ i.dangerPoint) ∧
                     (m.stopped = false →
                      m.stoppingPoint = i.dangerPoint + 1 - (i.currentSpeed - i.targetSpeed))

def FinalizeOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => m.stopped = o.stopped ∧
                     (m.stopped = false →
                      o.stoppingPoint = m.stoppingPoint)
