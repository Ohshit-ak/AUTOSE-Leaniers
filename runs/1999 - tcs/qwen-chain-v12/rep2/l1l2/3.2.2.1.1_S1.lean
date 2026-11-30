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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  commandSent : Bool
  mode : String
  action : String
  emergency : Bool
  deriving DecidableEq, Repr

def ComputeCommandContract : Contract Input Mid where
  pre  := fun i => i.mode ∈ ["manual", "auto"] ∧ i.emergency ∈ [true, false]
  post := fun i m => (m.commandSent = true ↔
    (i.mode = "manual" → i.action ≠ "" ∧ i.emergency = false) ∨
    (i.mode = "auto" → i.emergency = true)) ∧
    (m.mode = if i.mode = "manual" ∧ i.action = "" then "auto" else i.mode) ∧
    (m.action = if i.mode = "manual" ∧ i.action = "" then "" else i.action) ∧
    (m.emergency = i.emergency)

def ExecuteCommandContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.commandSent = m.commandSent) ∧
    (o.modeChanged = true ↔ m.commandSent = true ∧ m.mode = "manual" ∧ m.action ≠ "") ∧
    (o.emergencyAction = true ↔ m.commandSent = true ∧ m.emergency = true) ∧
    (o.commandSent = false ↔ o.modeChanged = false ∧ o.emergencyAction = false)

theorem po1 : Contract.Compatible ComputeCommandContract ExecuteCommandContract := by
  discharge_po1 [ComputeCommandContract, ExecuteCommandContract, Spec]

theorem po2 : Contract.Refines (ComputeCommandContract.seq ExecuteCommandContract) Spec := by
  discharge_po2 [ComputeCommandContract, ExecuteCommandContract, Spec]

-- L2 ComputeCommandContract (success=True)

def ComputeCommandContractImpl (x : Input) : Mid :=
  { commandSent := decide ((x.mode = "manual" → x.action ≠ "" ∧ x.emergency = false) ∨
    (x.mode = "auto" → x.emergency = true)),
    mode := if x.mode = "manual" ∧ x.action = "" then "auto" else x.mode,
    action := if x.mode = "manual" ∧ x.action = "" then "" else x.action,
    emergency := x.emergency }

theorem ComputeCommandContractImpl_ok : ComputeCommandContract.Satisfies ComputeCommandContractImpl := by
  discharge_po3 [ComputeCommandContract, ComputeCommandContractImpl]

-- L2 ExecuteCommandContract (success=False)

def ExecuteCommandContractImpl (x : Mid) : Output :=
  { commandSent := x.commandSent,
    modeChanged := decide (x.commandSent = true ∧ x.mode = "manual" ∧ x.action ≠ ""),
    emergencyAction := decide (x.commandSent = true ∧ x.emergency = true) }
