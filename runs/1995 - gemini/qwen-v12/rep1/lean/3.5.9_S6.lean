import ContractForge
open ContractForge

-- 3.5.9/S6: The software must be strictly modular, i.e. the functionality of a subsystem should correspond to that which belongs to that subsystem and only to that, so that software for different subsystems can be installed and maintained independently of all the rest.This is needed in particular for multi-instrument operation, for example, as instruments share the same subsystems on the telescope.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  subsystemA : Nat
  subsystemB : Nat
  subsystemC : Nat
  modify     : Bool
  deriving DecidableEq, Repr

structure Output where
  subsystemA : Nat
  subsystemB : Nat
  subsystemC : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => if i.modify then
                      o.subsystemA = i.subsystemA + 1 ∧
                      o.subsystemB = i.subsystemB + 2 ∧
                      o.subsystemC = i.subsystemC + 3
                    else
                      o.subsystemA = i.subsystemA ∧
                      o.subsystemB = i.subsystemB ∧
                      o.subsystemC = i.subsystemC

example : Spec.pre { subsystemA := 5, subsystemB := 10, subsystemC := 15, modify := true } ∧
          Spec.post { subsystemA := 5, subsystemB := 10, subsystemC := 15, modify := true }
                    { subsystemA := 6, subsystemB := 12, subsystemC := 18 } := by
  unfold Spec; decide

example : Spec.pre { subsystemA := 1, subsystemB := 2, subsystemC := 3, modify := false } ∧
          Spec.post { subsystemA := 1, subsystemB := 2, subsystemC := 3, modify := false }
                    { subsystemA := 1, subsystemB := 2, subsystemC := 3 } := by
  unfold Spec; decide
