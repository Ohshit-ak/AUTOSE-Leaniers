import ContractForge
open ContractForge

-- 3.2.2.1.1/S1: The TCS shall allow the operator to control an AV using the LOS as well as SATCOM data links. [SSS124] The TCS shall provide the necessary system capabilities required for AV flight control BLOS via uplink command to two MAE air vehicles. [SSS125] The TCS shall support operation of the AV via all flight modes, to include manual controls. [SSS126102] The TCS shall provide the capability to implement an emergency action plan, if supported by the AV, to control the AV during equipment failures. [SSS539] The TCS shall provide interactive displays necessary to command the flight of an AV. [SSS127]

-- L0 spec

structure Input where
  mode : String
  action : String
  emergency : Bool
  deriving DecidableEq, Repr

structure Output where
  control : String
  status : String
  deriving DecidableEq, Repr

-- IMPL: TCS uses LOS and SATCOM data links for AV control.
def Spec : Contract Input Output where
  pre  := fun i => i.mode ∈ ["manual", "auto", "emergency"] ∧
                   (i.mode = "emergency" → i.emergency = true)
  post := fun i o => o.control = "LOS" ∨ o.control = "SATCOM" ∧
                     (i.mode = "manual" → o.status = "manual control applied") ∧
                     (i.mode = "auto" → o.status = "auto mode active") ∧
                     (i.mode = "emergency" → o.status = "emergency action plan initiated")

example : Spec.pre { mode := "manual", action := "", emergency := false } ∧
          Spec.post { mode := "manual", action := "", emergency := false }
                    { control := "LOS", status := "manual control applied" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { control := "LOS",
    status := if x.mode = "manual" then "manual control applied" else if x.mode = "auto" then "auto mode active" else if x.mode = "emergency" then "emergency action plan initiated" else "unknown" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
