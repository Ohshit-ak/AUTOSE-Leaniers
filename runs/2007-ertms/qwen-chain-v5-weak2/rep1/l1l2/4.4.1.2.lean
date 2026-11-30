import ContractForge
open ContractForge

-- 4.4.1.2: Information received shall not influence the traction unit(s) with in-operative cabs.

-- L0 spec

structure TractionUnit where
  cabStatus : Bool -- true if the cab is in-operative, false otherwise
  powerLevel : Nat -- power level of the traction unit
  deriving DecidableEq, Repr

structure Input where
  cabStatuses : List Bool
  powerLevels : List Nat
  deriving DecidableEq, Repr

structure Output where
  cabStatuses : List Bool
  powerLevels : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabStatuses.Nodup ∧ i.powerLevels.Nodup
  post := fun i o => (o.cabStatuses = i.cabStatuses ∧ o.powerLevels = i.powerLevels) ∧
                     (o.cabStatuses.all (fun c => c ∨ (i.powerLevels.length = o.powerLevels.length)))

example : Spec.pre { cabStatuses := [true, false], powerLevels := [50, 75] } ∧
          Spec.post { cabStatuses := [true, false], powerLevels := [50, 75] }
                     { cabStatuses := [true, false], powerLevels := [50, 75] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  cabStatuses : List Bool
  powerLevels : List Nat
  intermediateResult : Nat -- intermediate result that depends on input
  deriving DecidableEq, Repr

def ComputeCabStatusContract : Contract Input Mid where
  pre  := fun i => i.cabStatuses.Nodup ∧ i.powerLevels.Nodup
  post := fun i m => (m.cabStatuses = i.cabStatuses ∧ m.powerLevels = i.powerLevels) ∧
                     (m.intermediateResult = i.powerLevels.length + 10) -- example intermediate result

def ApplyPowerLevelsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.cabStatuses = m.cabStatuses ∧ o.powerLevels = m.powerLevels ∧
                     (o.cabStatuses.all (fun c => c ∨ (m.intermediateResult = m.powerLevels.length)))

theorem po1 : Contract.Compatible ComputeCabStatusContract ApplyPowerLevelsContract := by
  discharge_po1 [ComputeCabStatusContract, ApplyPowerLevelsContract, Spec]

theorem po2 : Contract.Refines (ComputeCabStatusContract.seq ApplyPowerLevelsContract) Spec := by
  discharge_po2 [ComputeCabStatusContract, ApplyPowerLevelsContract, Spec]

-- L2 ComputeCabStatusContract (success=True)

def ComputeCabStatusContractImpl (x : Input) : Mid :=
  { cabStatuses := x.cabStatuses,
    powerLevels := x.powerLevels,
    intermediateResult := x.powerLevels.length + 10 }

theorem ComputeCabStatusContractImpl_ok : ComputeCabStatusContract.Satisfies ComputeCabStatusContractImpl := by
  discharge_po3 [ComputeCabStatusContract, ComputeCabStatusContractImpl]

-- L2 ApplyPowerLevelsContract (success=False)

def ApplyPowerLevelsContractImpl (x : Mid) : Output :=
  { cabStatuses := x.cabStatuses,
    powerLevels := x.powerLevels }
