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
    (o.startupMode = "Normal" ↔ i.haltedReason = "Planned") ∧
    (o.startupMode = "Recovery" ↔ i.haltedReason = "Unplanned" ∨ i.haltedReason = "Abnormal") ∧
    o.interactionLevel ≤ 5 ∧
    (o.functionProhibited = true ↔ o.interactionLevel < 5)

example : Spec.pre { powerApplied := true, haltedReason := "Planned" } ∧ Spec.post { powerApplied := true, haltedReason := "Planned" } { startupMode := "Normal", interactionLevel := 3, functionProhibited := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  startupMode : String
  interactionLevel : Nat
  deriving DecidableEq, Repr

def ComputeMidContract : Contract Input Mid where
  pre  := fun i => i.powerApplied
  post := fun i m => m.startupMode = "Normal" ↔ i.haltedReason = "Planned" ∧
                     m.startupMode = "Recovery" ↔ i.haltedReason = "Unplanned" ∨ i.haltedReason = "Abnormal" ∧
                     m.interactionLevel ≤ 5

def FinalizeOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.startupMode = m.startupMode ∧
                     o.interactionLevel = m.interactionLevel ∧
                     (o.functionProhibited = true ↔ m.interactionLevel < 5)
