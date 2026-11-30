import ContractForge
open ContractForge

-- 3.6.3/R8: A subgroup cannot be created when no group is selected
-- compiles: True · rejects_bad_example: None · checked: True

structure Group where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Subgroup where
  id : Nat
  name : String
  groupId : Option Nat
  deriving DecidableEq, Repr

structure Input where
  selectedGroup : Option Nat
  deriving DecidableEq, Repr

structure Output where
  created : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedGroup ≠ none
  post := fun i o => (o.created = true ↔ i.selectedGroup ≠ none)

example : Spec.pre { selectedGroup := some 1 } ∧
          Spec.post { selectedGroup := some 1 }
                     { created := true } := by
  unfold Spec; decide
