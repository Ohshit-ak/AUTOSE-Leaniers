import ContractForge
open ContractForge

-- 7.2.2.2: 7.2.2.2 It shall be possible for the user of an Operational radio to establish a call with each of the following types of controller (who are not permanently included in a shunting group) with a minimum number of actions being required: primary controller; (M) secondary controller; (M) power supply controller. (O)

-- L0 spec

structure Input where
  userActions : Nat
  primaryController : Bool
  secondaryController : Bool
  powerSupplyController : Bool
  deriving DecidableEq, Repr

structure Output where
  callEstablished : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userActions > 0
  post := fun i o => o.callEstablished ↔
    (i.primaryController = true) ∨
    (i.secondaryController = true) ∨
    (i.powerSupplyController = true)

example : Spec.pre { userActions := 1, primaryController := true, secondaryController := false, powerSupplyController := false } ∧
          Spec.post { userActions := 1, primaryController := true, secondaryController := false, powerSupplyController := false }
                    { callEstablished := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { callEstablished := decide ((x.primaryController = true) ∨
    (x.secondaryController = true) ∨
    (x.powerSupplyController = true)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
