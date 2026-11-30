import ContractForge
open ContractForge

-- 7.2.2.2: 7.2.2.2 It shall be possible for the user of an Operational radio to establish a call with each of the following types of controller (who are not permanently included in a shunting group) with a minimum number of actions being required: primary controller; (M) secondary controller; (M) power supply controller. (O)

-- L0 spec

structure Input where
  radio : String
  primaryController : String
  secondaryController : Option String
  powerSupplyController : Option String
  deriving DecidableEq, Repr

structure Output where
  callEstablished : Bool
  controller : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radio ≠ "" ∧ i.primaryController ≠ ""
  post := fun i o => (o.callEstablished = true ↔
    (o.controller = i.primaryController ∨
     (i.secondaryController.isSome ∧ o.controller = i.secondaryController.getD "not_set") ∨
     (i.powerSupplyController.isSome ∧ o.controller = i.powerSupplyController.getD "not_set")))

example : Spec.pre { radio := "R1", primaryController := "PC1", secondaryController := some "SC1", powerSupplyController := some "PS1" } ∧
          Spec.post { radio := "R1", primaryController := "PC1", secondaryController := some "SC1", powerSupplyController := some "PS1" }
                    { callEstablished := true, controller := "PC1" } := by
  unfold Spec; decide

example : Spec.pre { radio := "R1", primaryController := "PC1", secondaryController := some "SC1", powerSupplyController := some "PS1" } ∧
          Spec.post { radio := "R1", primaryController := "PC1", secondaryController := some "SC1", powerSupplyController := some "PS1" }
                    { callEstablished := true, controller := "SC1" } := by
  unfold Spec; decide

example : Spec.pre { radio := "R1", primaryController := "PC1", secondaryController := some "SC1", powerSupplyController := some "PS1" } ∧
          Spec.post { radio := "R1", primaryController := "PC1", secondaryController := some "SC1", powerSupplyController := some "PS1" }
                    { callEstablished := true, controller := "PS1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { callEstablished := true,
    controller := if x.secondaryController.isSome then x.secondaryController.getD "not_set"
                  else if x.powerSupplyController.isSome then x.powerSupplyController.getD "not_set"
                  else x.primaryController }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
