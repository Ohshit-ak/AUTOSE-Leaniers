import ContractForge
open ContractForge

-- 4.2.4.2/I4: Performance The performance of error-mode recovery is specific to the subsystem and is defined in the Functional specification for that subsystem. Normally, there is no recovery possible from a fatal error except to shut-down and then restart the subsystem. However, in the case of an instrument failure, it may be possible to continue operation by rescheduling to use observations that do not require that particular instrument For serious errors, it may be possible to continue operation with degraded performance. For example, failure of automatic tracking may require manual tracking; other errors may result in operation with a different instrument Under normal conditions, the number of warnings should be small. The system should monitor the rate of warning messages since an increase might indicate that some tuning or maintenance is appropriate. Ideally, such conditions should be noted by the subsystems before reaching the OCS level. Failure conditions should not cascade. That is, failure of one subsystem should not affect other, working, subsystems, including communication links.

-- L0 spec

structure Input where
  warnings : List String
  subsystemStatus : List Bool
  instrumentStatus : List Bool
  shutdown : Bool
  deriving DecidableEq, Repr

structure Output where
  warnings : List String
  subsystemStatus : List Bool
  instrumentStatus : List Bool
  shutdown : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.warnings.length < 100
  post := fun i o => (o.shutdown = true ↔
    (i.warnings.length = 0 ∧ i.subsystemStatus.all (fun s => s) ∧ i.instrumentStatus.all (fun i => i))) ∧
    (o.shutdown = false ↔
    (∃ w ∈ i.warnings, o.warnings.contains w ∧
    (i.subsystemStatus.any (fun s => ¬s) → o.subsystemStatus.any (fun s => s) ∧
    o.instrumentStatus.any (fun i => i) ∧ o.instrumentStatus.Nodup) ∨
    (i.warnings.length > 0 ∧ i.warnings.length ≤ 100) ∧
    o.subsystemStatus.any (fun s => s) ∧ o.instrumentStatus.any (fun i => i))) ∧
    o.warnings.length ≤ i.warnings.length ∧
    o.subsystemStatus.length = i.subsystemStatus.length ∧
    o.instrumentStatus.length = i.instrumentStatus.length

example : Spec.pre { warnings := ["Warning1", "Warning2"], subsystemStatus := [true, false], instrumentStatus := [true, true], shutdown := false } ∧ Spec.post { warnings := ["Warning1", "Warning2"], subsystemStatus := [true, false], instrumentStatus := [true, true], shutdown := false } { warnings := ["Warning1", "Warning2"], subsystemStatus := [true, false], instrumentStatus := [true, true], shutdown := false } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  warnings : List String
  subsystemStatus : List Bool
  instrumentStatus : List Bool
  shutdown : Bool
  deriving DecidableEq, Repr

def ComputeMidContract : Contract Input Mid where
  pre  := fun i => i.warnings.length < 100
  post := fun i m => m.warnings = i.warnings ∧
                     m.subsystemStatus = i.subsystemStatus ∧
                     m.instrumentStatus = i.instrumentStatus ∧
                     (m.shutdown = true ↔
                       (i.warnings.length = 0 ∧ i.subsystemStatus.all (fun s => s) ∧ i.instrumentStatus.all (fun i => i))) ∧
                     (m.shutdown = false ↔
                       (∃ w ∈ i.warnings, m.warnings.contains w ∧
                       (i.subsystemStatus.any (fun s => ¬s) → m.subsystemStatus.any (fun s => s) ∧
                       m.instrumentStatus.any (fun i => i) ∧ m.instrumentStatus.Nodup) ∨
                       (i.warnings.length > 0 ∧ i.warnings.length ≤ 100) ∧
                       m.subsystemStatus.any (fun s => s) ∧ m.instrumentStatus.any (fun i => i)))

def FinalizeOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.warnings.length ≤ m.warnings.length ∧
                     o.subsystemStatus.length = m.subsystemStatus.length ∧
                     o.instrumentStatus.length = m.instrumentStatus.length ∧
                     (o.shutdown = m.shutdown)
