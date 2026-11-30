import ContractForge
open ContractForge

-- 3.2.2.1.1/S1: The TCS shall allow the operator to control an AV using the LOS as well as SATCOM data links. [SSS124] The TCS shall provide the necessary system capabilities required for AV flight control BLOS via uplink command to two MAE air vehicles. [SSS125] The TCS shall support operation of the AV via all flight modes, to include manual controls. [SSS126102] The TCS shall provide the capability to implement an emergency action plan, if supported by the AV, to control the AV during equipment failures. [SSS539] The TCS shall provide interactive displays necessary to command the flight of an AV. [SSS127]

-- L0 spec

structure Input where
  mode : String
  actionPlan : Option String
  deriving DecidableEq, Repr

structure Output where
  controlMode : String
  actionPlanStatus : Bool
  deriving DecidableEq, Repr

-- IMPL: Uses a combination of LOS and SATCOM data links for AV control.
def Spec : Contract Input Output where
  pre  := fun i => i.mode ∈ ["manual", "auto"] ∧ i.actionPlan.isSome → i.actionPlan.get! ≠ ""
  post := fun i o => (o.controlMode = i.mode ↔ i.mode ∈ ["manual", "auto"]) ∧
                     (o.actionPlanStatus = true ↔ i.actionPlan.isSome ∧ i.actionPlan.get! ≠ "")

example : Spec.pre { mode := "manual", actionPlan := some "emergency" } ∧
          Spec.post { mode := "manual", actionPlan := some "emergency" }
                    { controlMode := "manual", actionPlanStatus := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { controlMode := if x.mode ∈ ["manual", "auto"] then x.mode else "auto",
    actionPlanStatus := decide (x.actionPlan.isSome ∧ x.actionPlan.get! ≠ "") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
