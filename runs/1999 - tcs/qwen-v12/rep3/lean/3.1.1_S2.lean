import ContractForge
open ContractForge

-- 3.1.1/S2: When the TCS Software is terminated normally the TCS shall enter the Normal Startup Mode of operation upon application of power. [SSS019] When the TCS software is halted due to an unplanned power interruption as well as abnormal program termination, then the TCS shall enter the Recovery Startup Mode upon application of power. [SSS020] During startup, the TCS shall determine which of the 5 levels of interaction are achievable by the TCS configuration. [SSS021] Levels of interaction higher than those achievable by a particular TCS configuration shall be prohibited. [SSS022] The TCS shall inform the operator if the operator attempts to execute a function prohibited as a result of the determined level of interaction. [SSS023]
-- compiles: True · rejects_bad_example: True · checked: True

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
