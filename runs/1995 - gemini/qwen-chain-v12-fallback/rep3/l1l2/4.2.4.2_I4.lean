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

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { subsystemStatus := if x.subsystemStatus = "fatal" then "shut-down" else if x.subsystemStatus = "instrument failure" ∧ x.warningCount > 0 then "rescheduling" else if x.subsystemStatus = "serious error" ∧ x.warningCount > 0 then "degraded performance" else x.subsystemStatus,
    warningCount := x.warningCount,
    recoveryMode := (x.subsystemStatus = "instrument failure" ∧ x.warningCount > 0) ∨ (x.subsystemStatus = "serious error" ∧ x.warningCount > 0),
    warningRate := if x.warningCount = 0 then 0 else if x.warningCount > 0 then x.warningCount else 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
