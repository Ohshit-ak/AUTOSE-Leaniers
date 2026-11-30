import ContractForge
open ContractForge

-- 3.1.1/S2: When the TCS Software is terminated normally the TCS shall enter the Normal Startup Mode of operation upon application of power. [SSS019] When the TCS software is halted due to an unplanned power interruption as well as abnormal program termination, then the TCS shall enter the Recovery Startup Mode upon application of power. [SSS020] During startup, the TCS shall determine which of the 5 levels of interaction are achievable by the TCS configuration. [SSS021] Levels of interaction higher than those achievable by a particular TCS configuration shall be prohibited. [SSS022] The TCS shall inform the operator if the operator attempts to execute a function prohibited as a result of the determined level of interaction. [SSS023]

-- L0 spec

structure Input where
  powerApplied : Bool
  haltedReason : String
  deriving DecidableEq, Repr

structure Output where
  startupMode : String
  interactionLevel : Nat
  functionProhibited : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.powerApplied
  post := fun i o =>
    (o.startupMode = "Normal" ↔ i.haltedReason = "planned") ∧
    (o.startupMode = "Recovery" ↔ i.haltedReason = "unplanned" ∨ i.haltedReason = "abnormal") ∧
    o.interactionLevel ≤ 5 ∧
    (o.functionProhibited = true ↔ o.interactionLevel < 5)

example : Spec.pre { powerApplied := true, haltedReason := "unplanned" } ∧
          Spec.post { powerApplied := true, haltedReason := "unplanned" }
                    { startupMode := "Recovery", interactionLevel := 3, functionProhibited := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  interactionLevel : Nat
  haltedReason : String
  deriving DecidableEq, Repr

def ComputeInteractionLevelContract : Contract Input Mid where
  pre  := fun i => i.powerApplied
  post := fun i m => (m.interactionLevel ≤ 5 ∧
                     (m.interactionLevel < 5 ↔ i.haltedReason = "unplanned" ∨ i.haltedReason = "abnormal")) ∧ m.haltedReason = i.haltedReason

def DetermineFunctionProhibitedContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.interactionLevel = m.interactionLevel ∧
                     o.functionProhibited = (m.interactionLevel < 5) ∧
                     (o.startupMode = "Normal" ↔ m.haltedReason = "planned") ∧
                     (o.startupMode = "Recovery" ↔ m.haltedReason = "unplanned" ∨ m.haltedReason = "abnormal")



theorem po1 : Contract.Compatible ComputeInteractionLevelContract DetermineFunctionProhibitedContract := by
  discharge_po1 [ComputeInteractionLevelContract, DetermineFunctionProhibitedContract, Spec]

theorem po2 : Contract.Refines (ComputeInteractionLevelContract.seq DetermineFunctionProhibitedContract) Spec := by
  discharge_po2 [ComputeInteractionLevelContract, DetermineFunctionProhibitedContract, Spec]

-- L2 ComputeInteractionLevelContract (success=True)

def ComputeInteractionLevelContractImpl (x : Input) : Mid :=
  { interactionLevel := if x.haltedReason = "unplanned" ∨ x.haltedReason = "abnormal" then 4 else 5,
    haltedReason := x.haltedReason }

theorem ComputeInteractionLevelContractImpl_ok : ComputeInteractionLevelContract.Satisfies ComputeInteractionLevelContractImpl := by
  discharge_po3 [ComputeInteractionLevelContract, ComputeInteractionLevelContractImpl]

-- L2 DetermineFunctionProhibitedContract (success=True)

def DetermineFunctionProhibitedContractImpl (x : Mid) : Output :=
  { startupMode := if x.haltedReason = "planned" then "Normal" else if x.haltedReason = "unplanned" ∨ x.haltedReason = "abnormal" then "Recovery" else "Unknown",
    interactionLevel := x.interactionLevel,
    functionProhibited := x.interactionLevel < 5 }

theorem DetermineFunctionProhibitedContractImpl_ok : DetermineFunctionProhibitedContract.Satisfies DetermineFunctionProhibitedContractImpl := by
  discharge_po3 [DetermineFunctionProhibitedContract, DetermineFunctionProhibitedContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DetermineFunctionProhibitedContractImpl ∘ ComputeInteractionLevelContractImpl) :=
  Contract.system_sound po1 po2 ComputeInteractionLevelContractImpl_ok DetermineFunctionProhibitedContractImpl_ok
