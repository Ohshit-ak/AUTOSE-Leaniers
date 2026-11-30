import ContractForge
open ContractForge

-- 3.6.3/R8: A subgroup cannot be created when no group is selected
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  selectedGroup : Option Nat
  deriving DecidableEq, Repr

structure Output where
  subgroupCreated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedGroup ≠ none
  post := fun i o => o.subgroupCreated = false ↔ i.selectedGroup = none

example : Spec.pre { selectedGroup := some 1 } ∧ Spec.post { selectedGroup := some 1 } { subgroupCreated := true } := by
  unfold Spec; decide
