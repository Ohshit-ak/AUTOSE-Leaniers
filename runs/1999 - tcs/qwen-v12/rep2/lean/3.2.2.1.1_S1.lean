import ContractForge
open ContractForge

-- 3.2.2.1.1/S1: The TCS shall allow the operator to control an AV using the LOS as well as SATCOM data links. [SSS124] The TCS shall provide the necessary system capabilities required for AV flight control BLOS via uplink command to two MAE air vehicles. [SSS125] The TCS shall support operation of the AV via all flight modes, to include manual controls. [SSS126102] The TCS shall provide the capability to implement an emergency action plan, if supported by the AV, to control the AV during equipment failures. [SSS539] The TCS shall provide interactive displays necessary to command the flight of an AV. [SSS127]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mode : String
  action : String
  emergency : Bool
  deriving DecidableEq, Repr

structure Output where
  commandSent : Bool
  modeChanged : Bool
  emergencyAction : Bool
  deriving DecidableEq, Repr

-- IMPL: TCS uses LOS and SATCOM data links to control AVs.
def Spec : Contract Input Output where
  pre  := fun i => i.mode ∈ ["manual", "auto"] ∧ i.emergency ∈ [true, false]
  post := fun i o => (o.commandSent = true ↔
    (i.mode = "manual" → i.action ≠ "" ∧ i.emergency = false) ∨
    (i.mode = "auto" → i.emergency = true)) ∧
    (o.modeChanged = true ↔ i.mode = "manual" ∧ i.action ≠ "") ∧
    (o.emergencyAction = true ↔ i.emergency = true) ∧
    (o.commandSent = false ↔ o.modeChanged = false ∧ o.emergencyAction = false)

example : Spec.pre { mode := "manual", action := "takeoff", emergency := false } ∧
          Spec.post { mode := "manual", action := "takeoff", emergency := false }
                    { commandSent := true, modeChanged := true, emergencyAction := false } := by
  unfold Spec; decide
