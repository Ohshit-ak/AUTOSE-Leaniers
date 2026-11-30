import ContractForge
open ContractForge

-- 3.1.1/S2: When the TCS Software is terminated normally the TCS shall enter the Normal Startup Mode of operation upon application of power. [SSS019] When the TCS software is halted due to an unplanned power interruption as well as abnormal program termination, then the TCS shall enter the Recovery Startup Mode upon application of power. [SSS020] During startup, the TCS shall determine which of the 5 levels of interaction are achievable by the TCS configuration. [SSS021] Levels of interaction higher than those achievable by a particular TCS configuration shall be prohibited. [SSS022] The TCS shall inform the operator if the operator attempts to execute a function prohibited as a result of the determined level of interaction. [SSS023]

-- L0 spec

structure Input where
  powerApplied : Bool
  interactionLevel : Nat -- 0 to 4, representing 5 levels of interaction
  interactionLevelAchieved : Nat
  unplannedPowerInterrupt : Bool -- True if the power interruption was unplanned
  deriving DecidableEq, Repr

structure Output where
  startupMode : String
  interactionLevelAchieved : Nat
  functionProhibited : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.powerApplied ∧ i.interactionLevelAchieved ≤ 4
  post := fun i o =>
    (o.startupMode = "Normal" ↔ i.powerApplied ∧ ¬i.unplannedPowerInterrupt ∧ i.powerApplied) ∧
    (o.startupMode = "Recovery" ↔ i.powerApplied ∧ i.unplannedPowerInterrupt) ∧
    (o.interactionLevelAchieved = i.interactionLevelAchieved ∧
     o.interactionLevelAchieved ≤ 4) ∧
    (o.functionProhibited = true ↔
     i.powerApplied ∧ o.interactionLevelAchieved < i.interactionLevel)

example : Spec.pre { powerApplied := true, interactionLevel := 2, interactionLevelAchieved := 2, unplannedPowerInterrupt := false } ∧
          Spec.post { powerApplied := true, interactionLevel := 2, interactionLevelAchieved := 2, unplannedPowerInterrupt := false }
                    { startupMode := "Normal", interactionLevelAchieved := 2, functionProhibited := false } := by
  unfold Spec; decide

example : Spec.pre { powerApplied := true, interactionLevel := 2, interactionLevelAchieved := 2, unplannedPowerInterrupt := true } ∧
          Spec.post { powerApplied := true, interactionLevel := 2, interactionLevelAchieved := 2, unplannedPowerInterrupt := true }
                    { startupMode := "Recovery", interactionLevelAchieved := 2, functionProhibited := false } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  interactionLevelAchieved : Nat
  functionProhibited : Bool
  unplannedPowerInterrupt : Bool
  powerProhibited : Bool
  deriving DecidableEq, Repr

def ComputeAchievedLevelContract : Contract Input Mid where
  pre  := fun i => i.powerApplied ∧ i.interactionLevelAchieved ≤ 4
  post := fun i m => (m.interactionLevelAchieved = i.interactionLevelAchieved ∧
    m.functionProhibited = (i.powerApplied ∧ i.interactionLevelAchieved < i.interactionLevel)) ∧
    m.unplannedPowerInterrupt = i.unplannedPowerInterrupt ∧
    m.powerProhibited = i.powerApplied

def DetermineStartupModeContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.startupMode = "Normal" ↔ m.powerProhibited ∧ ¬m.unplannedPowerInterrupt) ∧
    (o.startupMode = "Recovery" ↔ m.powerProhibited ∧ m.unplannedPowerInterrupt) ∧
    (o.interactionLevelAchieved = m.interactionLevelAchieved) ∧
    (o.functionProhibited = m.functionProhibited)

theorem po1 : Contract.Compatible ComputeAchievedLevelContract DetermineStartupModeContract := by
  discharge_po1 [ComputeAchievedLevelContract, DetermineStartupModeContract, Spec]

theorem po2 : Contract.Refines (ComputeAchievedLevelContract.seq DetermineStartupModeContract) Spec := by
  discharge_po2 [ComputeAchievedLevelContract, DetermineStartupModeContract, Spec]

-- L2 ComputeAchievedLevelContract (success=True)

def ComputeAchievedLevelContractImpl (x : Input) : Mid :=
  { interactionLevelAchieved := x.interactionLevelAchieved,
    functionProhibited := x.powerApplied ∧ x.interactionLevelAchieved < x.interactionLevel,
    unplannedPowerInterrupt := x.unplannedPowerInterrupt,
    powerProhibited := x.powerApplied }

theorem ComputeAchievedLevelContractImpl_ok : ComputeAchievedLevelContract.Satisfies ComputeAchievedLevelContractImpl := by
  discharge_po3 [ComputeAchievedLevelContract, ComputeAchievedLevelContractImpl]

-- L2 DetermineStartupModeContract (success=True)

def DetermineStartupModeContractImpl (x : Mid) : Output :=
  { startupMode := if x.powerProhibited ∧ ¬x.unplannedPowerInterrupt then "Normal" else if x.powerProhibited ∧ x.unplannedPowerInterrupt then "Recovery" else "Unknown",
    interactionLevelAchieved := x.interactionLevelAchieved,
    functionProhibited := x.functionProhibited }

theorem DetermineStartupModeContractImpl_ok : DetermineStartupModeContract.Satisfies DetermineStartupModeContractImpl := by
  discharge_po3 [DetermineStartupModeContract, DetermineStartupModeContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DetermineStartupModeContractImpl ∘ ComputeAchievedLevelContractImpl) :=
  Contract.system_sound po1 po2 ComputeAchievedLevelContractImpl_ok DetermineStartupModeContractImpl_ok
