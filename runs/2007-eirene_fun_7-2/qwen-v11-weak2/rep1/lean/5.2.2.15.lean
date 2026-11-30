import ContractForge
open ContractForge

-- 5.2.2.15: 5.2.2.15 The call shall continue until terminated by the calling driver, an authorised controller or the network. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  driverId   : Nat
  controller : Option Nat
  terminated : Bool
  deriving DecidableEq, Repr

structure Input where
  driverId   : Nat
  controller : Option Nat
  terminated : Bool
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.terminated ↔
    (i.driverId = i.driverId ∧ i.controller.isNone ∨
     i.controller.isSome ∧ i.controller.getD i.driverId = i.driverId ∨
     i.terminated = true) ∧
    (o.terminated = false ↔
     (i.driverId = i.driverId ∧ i.controller.isNone ∧ i.terminated = false) ∨
     (i.controller.isSome ∧ i.controller.getD i.driverId ≠ i.driverId ∧ i.terminated = false))

example : Spec.pre { driverId := 1, controller := (some 0), terminated := false } ∧ Spec.post { driverId := 1, controller := (some 0), terminated := false } { terminated := false } := by
  unfold Spec; decide
