import ContractForge
open ContractForge

-- 3.1.1/S2: When the TCS Software is terminated normally the TCS shall enter the Normal Startup Mode of operation upon application of power. [SSS019] When the TCS software is halted due to an unplanned power interruption as well as abnormal program termination, then the TCS shall enter the Recovery Startup Mode upon application of power. [SSS020] During startup, the TCS shall determine which of the 5 levels of interaction are achievable by the TCS configuration. [SSS021] Levels of interaction higher than those achievable by a particular TCS configuration shall be prohibited. [SSS022] The TCS shall inform the operator if the operator attempts to execute a function prohibited as a result of the determined level of interaction. [SSS023]

-- L0 spec

structure Input where
  powerApplied : Bool
  interactionLevel : Nat -- 0 to 4, representing 5 levels of interaction
  unplannedPowerInterruption : Bool -- True if power was interrupted unplanned
  deriving DecidableEq, Repr

structure Output where
  startupMode : String -- "Normal" or "Recovery"
  interactionLevelAchieved : Nat
  operatorMessage : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.powerApplied
  post := fun i o =>
    (o.startupMode = "Normal" ↔ i.powerApplied ∧ ¬i.unplannedPowerInterruption) ∧
    (o.startupMode = "Recovery" ↔ i.powerApplied ∧ i.unplannedPowerInterruption) ∧
    (o.interactionLevelAchieved ≤ i.interactionLevel) ∧
    (o.operatorMessage = some "Function prohibited" ↔
      i.interactionLevel < o.interactionLevelAchieved)

example : Spec.pre { powerApplied := true, interactionLevel := 3, unplannedPowerInterruption := false } ∧
          Spec.post { powerApplied := true, interactionLevel := 3, unplannedPowerInterruption := false }
                    { startupMode := "Normal", interactionLevelAchieved := 3, operatorMessage := none } := by
  unfold Spec; decide

example : Spec.pre { powerApplied := true, interactionLevel := 2, unplannedPowerInterruption := true } ∧
          Spec.post { powerApplied := true, interactionLevel := 2, unplannedPowerInterruption := true }
                    { startupMode := "Recovery", interactionLevelAchieved := 2, operatorMessage := none } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  interactionLevelAchieved : Nat
  operatorMessage : Option String
  powerApplied : Bool
  unplannedPowerInterruption : Bool
  interactionLevel : Nat
  deriving DecidableEq, Repr

def ComputeLevelAchievedContract : Contract Input Mid where
  pre  := fun i => i.powerApplied
  post := fun i m => (m.interactionLevelAchieved ≤ i.interactionLevel ∧
                     (m.operatorMessage = some "Function prohibited" ↔ i.interactionLevel < m.interactionLevelAchieved)) ∧ m.powerApplied = i.powerApplied ∧ m.unplannedPowerInterruption = i.unplannedPowerInterruption ∧ m.interactionLevel = i.interactionLevel

def DetermineStartupModeContract : Contract Mid Output where
  pre  := fun m => m.interactionLevelAchieved ≤ m.interactionLevelAchieved ∧
                   (m.operatorMessage = some "Function prohibited" ↔ m.interactionLevelAchieved < m.interactionLevelAchieved)
  post := fun m o => (o.startupMode = "Normal" ↔ m.powerApplied ∧ ¬m.unplannedPowerInterruption) ∧
    (o.startupMode = "Recovery" ↔ m.powerApplied ∧ m.unplannedPowerInterruption) ∧
    (o.interactionLevelAchieved = m.interactionLevelAchieved) ∧
    (o.operatorMessage = some "Function prohibited" ↔ m.interactionLevel < m.interactionLevelAchieved)



theorem po1 : Contract.Compatible ComputeLevelAchievedContract DetermineStartupModeContract := by
  discharge_po1 [ComputeLevelAchievedContract, DetermineStartupModeContract, Spec]

theorem po2 : Contract.Refines (ComputeLevelAchievedContract.seq DetermineStartupModeContract) Spec := by
  discharge_po2 [ComputeLevelAchievedContract, DetermineStartupModeContract, Spec]

-- L2 ComputeLevelAchievedContract (success=True)

def ComputeLevelAchievedContractImpl (x : Input) : Mid :=
  { interactionLevelAchieved := x.interactionLevel,
    operatorMessage := if x.interactionLevel < x.interactionLevel then some "Function prohibited" else none,
    powerApplied := x.powerApplied,
    unplannedPowerInterruption := x.unplannedPowerInterruption,
    interactionLevel := x.interactionLevel }

theorem ComputeLevelAchievedContractImpl_ok : ComputeLevelAchievedContract.Satisfies ComputeLevelAchievedContractImpl := by
  discharge_po3 [ComputeLevelAchievedContract, ComputeLevelAchievedContractImpl]

-- L2 DetermineStartupModeContract (success=True)

def DetermineStartupModeContractImpl (x : Mid) : Output :=
  { startupMode := if x.powerApplied ∧ ¬x.unplannedPowerInterruption then "Normal" else if x.powerApplied ∧ x.unplannedPowerInterruption then "Recovery" else "None",
    interactionLevelAchieved := x.interactionLevelAchieved,
    operatorMessage := if x.interactionLevel < x.interactionLevelAchieved then some "Function prohibited" else none }

theorem DetermineStartupModeContractImpl_ok : DetermineStartupModeContract.Satisfies DetermineStartupModeContractImpl := by
  discharge_po3 [DetermineStartupModeContract, DetermineStartupModeContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DetermineStartupModeContractImpl ∘ ComputeLevelAchievedContractImpl) :=
  Contract.system_sound po1 po2 ComputeLevelAchievedContractImpl_ok DetermineStartupModeContractImpl_ok
