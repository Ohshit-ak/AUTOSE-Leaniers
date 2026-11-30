import ContractForge
open ContractForge

-- 3.10.3/R11: An entry must belong to a group to be created
-- compiles: True · rejects_bad_example: True · checked: True

structure Group where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Entry where
  id : Nat
  group : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  groups : List Group
  name : String
  deriving DecidableEq, Repr

structure Output where
  entry : Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.groups.Nodup ∧ i.name ≠ ""
  post := fun i o => o.entry.group ∈ i.groups.map (·.id) ∧
                     o.entry.name = i.name ∧
                     o.entry.id = i.groups.length

example : Spec.pre { groups := [{ id := 1, name := "Group1" }],
                     name := "NewEntry" } ∧
          Spec.post { groups := [{ id := 1, name := "Group1" }],
                      name := "NewEntry" }
                    { entry := { id := 1, group := 1, name := "NewEntry" } } := by
  unfold Spec; decide
