import ContractForge
open ContractForge

-- 3.10.3/R11: An entry must belong to a group to be created
-- compiles: True · rejects_bad_example: None · checked: True

structure Group where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Entry where
  id : Nat
  name : String
  group : Option Group
  deriving DecidableEq, Repr

structure Input where
  name : String
  group : Option Group
  deriving DecidableEq, Repr

structure Output where
  entry : Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.group.isSome
  post := fun i o => o.entry.name = i.name ∧
                     o.entry.group = i.group ∧
                     o.entry.id ≠ 0

example : Spec.pre { name := "New Entry", group := some { id := 1, name := "Group1" } } ∧
          Spec.post { name := "New Entry", group := some { id := 1, name := "Group1" } }
                    { entry := { id := 2, name := "New Entry", group := some { id := 1, name := "Group1" } } } := by
  unfold Spec; decide
