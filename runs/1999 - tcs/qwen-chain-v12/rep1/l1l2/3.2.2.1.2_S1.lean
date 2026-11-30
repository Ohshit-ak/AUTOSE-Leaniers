import ContractForge
open ContractForge

-- 3.2.2.1.2/S1: The TCS shall have the capability to command the AV to use the navigation methods inherent to the selected AV. [SSS130] The operator shall have the capability to initiate as well as change, to include as a minimum manual override, UAV navigation methods by sending the proper control commands to the UAV. [SSS131]

-- L0 spec

structure Input where
  navigationMethod : String
  operatorCommand  : String
  deriving DecidableEq, Repr

structure Output where
  navigationMethod : String
  controlCommand   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operatorCommand ≠ ""
  post := fun i o => (o.navigationMethod = i.navigationMethod ↔ i.operatorCommand = "continue") ∧
                     (o.navigationMethod = "manual override" ↔ i.operatorCommand = "override") ∧
                     (o.controlCommand = "continue" ↔ i.operatorCommand = "continue") ∧
                     (o.controlCommand = "override" ↔ i.operatorCommand = "override")

example : Spec.pre { navigationMethod := "auto", operatorCommand := "override" } ∧
          Spec.post { navigationMethod := "auto", operatorCommand := "override" }
                     { navigationMethod := "manual override", controlCommand := "override" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { navigationMethod := if x.operatorCommand = "continue" then x.navigationMethod else if x.operatorCommand = "override" then "manual override" else "auto",
    controlCommand := if x.operatorCommand = "continue" then "continue" else if x.operatorCommand = "override" then "override" else "continue" }
