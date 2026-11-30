import ContractForge
open ContractForge

-- 3.2.2.1.2/S1: The TCS shall have the capability to command the AV to use the navigation methods inherent to the selected AV. [SSS130] The operator shall have the capability to initiate as well as change, to include as a minimum manual override, UAV navigation methods by sending the proper control commands to the UAV. [SSS131]

-- L0 spec

structure Input where
  navigationMethod : String
  overrideMode     : Bool
  deriving DecidableEq, Repr

structure Output where
  navigationMethod : String
  overrideMode     : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.navigationMethod ≠ ""
  post := fun i o => o.navigationMethod = i.navigationMethod ∧
                     (o.overrideMode = true ↔ i.overrideMode = true) ∧
                     (o.overrideMode = false ↔ i.overrideMode = false) ∧
                     (o.overrideMode = true → i.navigationMethod = "manual") ∧
                     (o.overrideMode = false → i.navigationMethod ≠ "manual")

example : Spec.pre { navigationMethod := "manual", overrideMode := true } ∧ Spec.post { navigationMethod := "manual", overrideMode := true } { navigationMethod := "manual", overrideMode := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { navigationMethod := x.navigationMethod,
    overrideMode := decide (x.overrideMode = true) ∧
                   (x.overrideMode = false → x.navigationMethod ≠ "manual") }
