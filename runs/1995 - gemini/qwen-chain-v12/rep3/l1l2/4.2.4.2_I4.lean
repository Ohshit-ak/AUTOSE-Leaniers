import ContractForge
open ContractForge

-- 4.2.4.2/I4: Performance The performance of error-mode recovery is specific to the subsystem and is defined in the Functional specification for that subsystem. Normally, there is no recovery possible from a fatal error except to shut-down and then restart the subsystem. However, in the case of an instrument failure, it may be possible to continue operation by rescheduling to use observations that do not require that particular instrument For serious errors, it may be possible to continue operation with degraded performance. For example, failure of automatic tracking may require manual tracking; other errors may result in operation with a different instrument Under normal conditions, the number of warnings should be small. The system should monitor the rate of warning messages since an increase might indicate that some tuning or maintenance is appropriate. Ideally, such conditions should be noted by the subsystems before reaching the OCS level. Failure conditions should not cascade. That is, failure of one subsystem should not affect other, working, subsystems, including communication links.

-- L0 spec

structure Input where
  subsystemStatus : String
  warningCount    : Nat
  deriving DecidableEq, Repr

structure Output where
  subsystemStatus : String
  warningCount    : Nat
  recoveryMode    : Bool
  warningRate     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystemStatus ≠ "fatal"
  post := fun i o => (o.recoveryMode = true ↔
    (i.subsystemStatus = "instrument failure" ∧
     o.subsystemStatus = "rescheduling" ∨
     i.subsystemStatus = "serious error" ∧
     o.subsystemStatus = "degraded performance")) ∧
    (o.warningCount = i.warningCount) ∧
    (o.warningRate = i.warningCount) ∨
    (o.warningRate = 0 ∧ i.warningCount > 0) ∧
    (o.subsystemStatus = "shut-down" ↔ i.subsystemStatus = "fatal") ∧
    (o.warningRate ≤ 100) ∧
    (o.warningRate = 0 → o.warningCount = 0) ∧
    (o.warningCount > 0 → o.warningRate > 0)

example : Spec.pre { subsystemStatus := "serious error", warningCount := 5 } ∧
          Spec.post { subsystemStatus := "serious error", warningCount := 5 }
                    { subsystemStatus := "degraded performance", warningCount := 5, recoveryMode := true, warningRate := 5 } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  recoveryMode : Bool
  subsystemStatus : String
  warningCount : Nat
  deriving DecidableEq, Repr

def ComputeRecoveryModeContract : Contract Input Mid where
  pre  := fun i => i.subsystemStatus ≠ "fatal"
  post := fun i m => (m.recoveryMode = true ↔
    (i.subsystemStatus = "instrument failure" ∧ m.subsystemStatus = "rescheduling" ∨
     i.subsystemStatus = "serious error" ∧ m.subsystemStatus = "degraded performance")) ∧
    (m.warningCount = i.warningCount) ∧
    (m.subsystemStatus = "shut-down" ↔ i.subsystemStatus = "fatal")

def ComputeWarningFieldsContract : Contract Mid Output where
  pre  := fun m => m.subsystemStatus ≠ "shut-down"
  post := fun m o => (o.recoveryMode = m.recoveryMode) ∧
    (o.subsystemStatus = m.subsystemStatus) ∧
    (o.warningCount = m.warningCount) ∧
    (o.warningRate = m.warningCount) ∨
    (o.warningRate = 0 ∧ m.warningCount > 0) ∧
    (o.subsystemStatus = "shut-down" ↔ m.subsystemStatus = "shut-down") ∧
    (o.warningRate ≤ 100) ∧
    (o.warningRate = 0 → o.warningCount = 0) ∧
    (o.warningCount > 0 → o.warningRate > 0)

theorem po1 : Contract.Compatible ComputeRecoveryModeContract ComputeWarningFieldsContract := by
  discharge_po1 [ComputeRecoveryModeContract, ComputeWarningFieldsContract, Spec]

theorem po2 : Contract.Refines (ComputeRecoveryModeContract.seq ComputeWarningFieldsContract) Spec := by
  discharge_po2 [ComputeRecoveryModeContract, ComputeWarningFieldsContract, Spec]

-- L2 ComputeRecoveryModeContract (success=False)

def ComputeRecoveryModeContractImpl (x : Input) : Mid :=
  { recoveryMode := decide (x.subsystemStatus = "instrument failure" ∧ "rescheduling" = "rescheduling" ∨ x.subsystemStatus = "serious error" ∧ "degraded performance" = "degraded performance"),
    subsystemStatus := if x.subsystemStatus = "fatal" then "shut-down" else x.subsystemStatus,
    warningCount := x.warningCount }

-- L2 ComputeWarningFieldsContract (success=True)

def ComputeWarningFieldsContractImpl (x : Mid) : Output :=
  { subsystemStatus := x.subsystemStatus,
    warningCount := x.warningCount,
    recoveryMode := x.recoveryMode,
    warningRate := if x.warningCount = 0 then 0 else x.warningCount }

theorem ComputeWarningFieldsContractImpl_ok : ComputeWarningFieldsContract.Satisfies ComputeWarningFieldsContractImpl := by
  discharge_po3 [ComputeWarningFieldsContract, ComputeWarningFieldsContractImpl]
