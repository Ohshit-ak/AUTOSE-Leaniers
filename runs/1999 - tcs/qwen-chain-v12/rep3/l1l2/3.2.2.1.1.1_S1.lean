import ContractForge
open ContractForge

-- 3.2.2.1.1.1/S1: The TCS shall allow the operator to command the flight behavior characteristics inherent to the selected AV. [SSS128] The operator shall have the capability to initiate as well as change, to include as a minimum manual override, flight behaviors by sending the proper control commands to the UAV. [SSS129]

-- L0 spec

structure Input where
  flightBehavior : String
  overrideMode   : Bool
  command       : String
  deriving DecidableEq, Repr

structure Output where
  flightBehavior : String
  overrideMode   : Bool
  success        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command ≠ ""
  post := fun i o => (o.success = true ↔
    (i.overrideMode = true → o.flightBehavior = i.command) ∧
    (i.overrideMode = false → o.flightBehavior = i.flightBehavior)) ∧
    (o.success = false ↔
      i.overrideMode = false ∧ i.flightBehavior ≠ i.command)

example : Spec.pre { flightBehavior := "hover", overrideMode := true, command := "land" } ∧ Spec.post { flightBehavior := "hover", overrideMode := true, command := "land" } { flightBehavior := "land", overrideMode := true, success := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  flightBehavior : String
  overrideMode : Bool
  command : String
  deriving DecidableEq, Repr

def ComputeBehaviorContract : Contract Input Mid where
  pre  := fun i => i.command ≠ ""
  post := fun i m => (m.flightBehavior = if i.overrideMode then i.command else i.flightBehavior) ∧ m.overrideMode = i.overrideMode ∧ m.command = i.command

def FinalizeOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.success = true ↔
    (m.flightBehavior = m.flightBehavior ∧
     (m.overrideMode = true → o.flightBehavior = m.command) ∧
     (m.overrideMode = false → o.flightBehavior = m.flightBehavior))) ∧
    (o.success = false ↔
      m.overrideMode = false ∧ m.flightBehavior ≠ m.command)



theorem po1 : Contract.Compatible ComputeBehaviorContract FinalizeOutputContract := by
  discharge_po1 [ComputeBehaviorContract, FinalizeOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeBehaviorContract.seq FinalizeOutputContract) Spec := by
  discharge_po2 [ComputeBehaviorContract, FinalizeOutputContract, Spec]

-- L2 ComputeBehaviorContract (success=True)

def ComputeBehaviorContractImpl (x : Input) : Mid :=
  { flightBehavior := if x.overrideMode then x.command else x.flightBehavior,
    overrideMode := x.overrideMode,
    command := x.command }

theorem ComputeBehaviorContractImpl_ok : ComputeBehaviorContract.Satisfies ComputeBehaviorContractImpl := by
  discharge_po3 [ComputeBehaviorContract, ComputeBehaviorContractImpl]

-- L2 FinalizeOutputContract (success=False)

def FinalizeOutputContractImpl (x : Mid) : Output :=
  { flightBehavior := if x.overrideMode then x.command else x.flightBehavior,
    overrideMode := x.overrideMode,
    success := decide (¬ (x.overrideMode = false ∧ x.flightBehavior ≠ x.command)) }
