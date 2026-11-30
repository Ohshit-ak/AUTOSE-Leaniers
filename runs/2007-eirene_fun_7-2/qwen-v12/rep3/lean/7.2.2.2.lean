import ContractForge
open ContractForge

-- 7.2.2.2: 7.2.2.2 It shall be possible for the user of an Operational radio to establish a call with each of the following types of controller (who are not permanently included in a shunting group) with a minimum number of actions being required: primary controller; (M) secondary controller; (M) power supply controller. (O)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  userActions : Nat
  primaryController : Bool
  secondaryController : Bool
  powerSupplyController : Bool
  deriving DecidableEq, Repr

structure Output where
  callEstablished : Bool
  primaryControllerCall : Bool
  secondaryControllerCall : Bool
  powerSupplyControllerCall : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userActions ≥ 1
  post := fun i o =>
    o.callEstablished = true ∧
    (o.primaryControllerCall ↔ i.primaryController = true) ∧
    (o.secondaryControllerCall ↔ i.secondaryController = true) ∧
    (o.powerSupplyControllerCall ↔ i.powerSupplyController = true)

example : Spec.pre { userActions := 1, primaryController := true, secondaryController := true, powerSupplyController := true } ∧
          Spec.post { userActions := 1, primaryController := true, secondaryController := true, powerSupplyController := true }
                    { callEstablished := true, primaryControllerCall := true, secondaryControllerCall := true, powerSupplyControllerCall := true } := by
  unfold Spec; decide
