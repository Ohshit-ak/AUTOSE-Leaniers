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
  group : Option Group
  name : String
  deriving DecidableEq, Repr

structure Output where
  entry : Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.group.isSome
  post := fun i o => o.entry.group = i.group ∧
                     o.entry.name = i.name ∧
                     o.entry.group.isSome

example : Spec.pre { group := some { id := 1, name := "Group1" }, name := "Entry1" } ∧
          Spec.post { group := some { id := 1, name := "Group1" }, name := "Entry1" }
                    { entry := { id := 1, name := "Entry1", group := some { id := 1, name := "Group1" } } } := by
  unfold Spec; decide
