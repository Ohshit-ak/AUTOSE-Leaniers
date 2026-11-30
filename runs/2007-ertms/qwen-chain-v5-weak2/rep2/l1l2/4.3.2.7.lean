import ContractForge
open ContractForge

-- 4.3.2.7: Where failure to apply the full service brake is detected the emergency brake shall stop the train in rear of the danger point.

-- L0 spec

structure Input where
  currentSpeed : Nat
  targetSpeed  : Nat
  brakeApplied : Bool
  dangerPoint  : Nat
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
                      o.stoppingPoint = i.dangerPoint + 1 + (i.currentSpeed - i.targetSpeed) / 2)

example : Spec.pre { currentSpeed := 0, targetSpeed := 0, brakeApplied := false, dangerPoint := 500 } ∧ Spec.post { currentSpeed := 0, targetSpeed := 0, brakeApplied := false, dangerPoint := 500 } { stopped := false, stoppingPoint := 501 } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  stoppingPoint : Nat
  dangerPoint : Nat
  currentSpeed : Nat
  targetSpeed : Nat
  brakeApplied : Bool
  deriving DecidableEq, Repr

def ComputeStoppingPointContract : Contract Input Mid where
  pre  := fun i => i.brakeApplied = false
  post := fun i m => (m.stoppingPoint = i.dangerPoint + 1 + (i.currentSpeed - i.targetSpeed) / 2) ∧
                     (m.dangerPoint = i.dangerPoint) ∧
                     (m.currentSpeed = i.currentSpeed) ∧
                     (m.targetSpeed = i.targetSpeed) ∧
                     (m.brakeApplied = false)

def DetermineStopContract : Contract Mid Output where
  pre  := fun m => m.brakeApplied = false
  post := fun m o => (o.stopped = true ↔ m.brakeApplied = true ∧ m.currentSpeed ≤ m.dangerPoint) ∧
                     (o.stopped = false → o.stoppingPoint = m.stoppingPoint)

theorem po1 : Contract.Compatible ComputeStoppingPointContract DetermineStopContract := by
  discharge_po1 [ComputeStoppingPointContract, DetermineStopContract, Spec]

theorem po2 : Contract.Refines (ComputeStoppingPointContract.seq DetermineStopContract) Spec := by
  discharge_po2 [ComputeStoppingPointContract, DetermineStopContract, Spec]

-- L2 ComputeStoppingPointContract (success=True)

def ComputeStoppingPointContractImpl (x : Input) : Mid :=
  { stoppingPoint := x.dangerPoint + 1 + (x.currentSpeed - x.targetSpeed) / 2,
    dangerPoint := x.dangerPoint,
    currentSpeed := x.currentSpeed,
    targetSpeed := x.targetSpeed,
    brakeApplied := false }

theorem ComputeStoppingPointContractImpl_ok : ComputeStoppingPointContract.Satisfies ComputeStoppingPointContractImpl := by
  discharge_po3 [ComputeStoppingPointContract, ComputeStoppingPointContractImpl]

-- L2 DetermineStopContract (success=True)

def DetermineStopContractImpl (x : Mid) : Output :=
  { stopped := decide (x.brakeApplied = true ∧ x.currentSpeed ≤ x.dangerPoint),
    stoppingPoint := if x.brakeApplied = true ∧ x.currentSpeed ≤ x.dangerPoint then x.stoppingPoint else x.stoppingPoint }

theorem DetermineStopContractImpl_ok : DetermineStopContract.Satisfies DetermineStopContractImpl := by
  discharge_po3 [DetermineStopContract, DetermineStopContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DetermineStopContractImpl ∘ ComputeStoppingPointContractImpl) :=
  Contract.system_sound po1 po2 ComputeStoppingPointContractImpl_ok DetermineStopContractImpl_ok
