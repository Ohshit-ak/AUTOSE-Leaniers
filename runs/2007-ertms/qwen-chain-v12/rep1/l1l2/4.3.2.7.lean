import ContractForge
open ContractForge

-- 4.3.2.7: Where failure to apply the full service brake is detected the emergency brake shall stop the train in rear of the danger point.

-- L0 spec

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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  stoppingPoint : Nat
  deriving DecidableEq, Repr

def ComputeStoppingPointContract : Contract Input Mid where
  pre  := fun i => i.serviceBrakeApplied = false ∧ i.emergencyBrakeApplied = true
  post := fun i m => m.stoppingPoint = i.dangerPoint - i.trainSpeed ∧
                     i.trainSpeed ≤ i.dangerPoint - m.stoppingPoint

def DetermineTrainStoppedContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.trainStopped = true ∧ o.stoppingPoint = m.stoppingPoint

theorem po1 : Contract.Compatible ComputeStoppingPointContract DetermineTrainStoppedContract := by
  discharge_po1 [ComputeStoppingPointContract, DetermineTrainStoppedContract, Spec]

theorem po2 : Contract.Refines (ComputeStoppingPointContract.seq DetermineTrainStoppedContract) Spec := by
  discharge_po2 [ComputeStoppingPointContract, DetermineTrainStoppedContract, Spec]

-- L2 ComputeStoppingPointContract (success=False)

def ComputeStoppingPointContractImpl (x : Input) : Mid :=
  { stoppingPoint := x.dangerPoint - x.trainSpeed }

-- L2 DetermineTrainStoppedContract (success=True)

def DetermineTrainStoppedContractImpl (x : Mid) : Output :=
  { trainStopped := true,
    stoppingPoint := x.stoppingPoint }

theorem DetermineTrainStoppedContractImpl_ok : DetermineTrainStoppedContract.Satisfies DetermineTrainStoppedContractImpl := by
  discharge_po3 [DetermineTrainStoppedContract, DetermineTrainStoppedContractImpl]
