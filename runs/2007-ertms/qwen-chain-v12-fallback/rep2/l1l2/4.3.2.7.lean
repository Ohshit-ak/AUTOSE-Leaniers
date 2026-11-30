import ContractForge
open ContractForge

-- 4.3.2.7: Where failure to apply the full service brake is detected the emergency brake shall stop the train in rear of the danger point.

-- L0 spec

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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  stopped : Bool
  stoppingPoint : Nat
  dangerPoint : Nat
  currentSpeed : Nat
  deriving DecidableEq, Repr

def ComputeStoppingPointContract : Contract Input Mid where
  pre  := fun i => i.brakeApplied = false
  post := fun i m => (m.stopped = true ↔
                     i.currentSpeed ≤ i.dangerPoint - i.dangerPoint / 2 ∧
                     (m.stopped = false →
                      m.stoppingPoint = i.dangerPoint - (i.currentSpeed * 2) / 3)) ∧ m.dangerPoint = i.dangerPoint ∧ m.currentSpeed = i.currentSpeed

def DetermineStoppabilityContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.stopped = m.stopped ∧
                     o.stoppingPoint = m.stoppingPoint ∧
                     (o.stopped = true ↔
                      m.stoppingPoint = m.dangerPoint - (m.currentSpeed * 2) / 3) ∧
                     (o.stopped = false →
                      o.stoppingPoint = m.dangerPoint - (m.currentSpeed * 2) / 3)



theorem po1 : Contract.Compatible ComputeStoppingPointContract DetermineStoppabilityContract := by
  discharge_po1 [ComputeStoppingPointContract, DetermineStoppabilityContract, Spec]

theorem po2 : Contract.Refines (ComputeStoppingPointContract.seq DetermineStoppabilityContract) Spec := by
  discharge_po2 [ComputeStoppingPointContract, DetermineStoppabilityContract, Spec]

-- L2 ComputeStoppingPointContract (success=True)

def ComputeStoppingPointContractImpl (x : Input) : Mid :=
  { stopped := decide (x.currentSpeed ≤ x.dangerPoint - x.dangerPoint / 2),
    stoppingPoint := if decide (x.currentSpeed ≤ x.dangerPoint - x.dangerPoint / 2) = false then x.dangerPoint - (x.currentSpeed * 2) / 3 else 0,
    dangerPoint := x.dangerPoint,
    currentSpeed := x.currentSpeed }

theorem ComputeStoppingPointContractImpl_ok : ComputeStoppingPointContract.Satisfies ComputeStoppingPointContractImpl := by
  discharge_po3 [ComputeStoppingPointContract, ComputeStoppingPointContractImpl]

-- L2 DetermineStoppabilityContract (success=False)

def DetermineStoppabilityContractImpl (x : Mid) : Output :=
  { stopped := decide (x.stoppingPoint = x.dangerPoint - (x.currentSpeed * 2) / 3),
    stoppingPoint := x.stoppingPoint }
