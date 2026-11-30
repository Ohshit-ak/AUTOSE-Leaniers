import ContractForge
open ContractForge

-- 3.6.1/S2: The user can create a new group or subgroups into an existing group.
-- compiles: False · rejects_bad_example: None · checked: False

structure Group where
  id      : Nat
  name    : String
  parent  : Option Nat
  deriving DecidableEq, Repr

structure Input where
  groups : List Group
  name   : String
  parent : Option Nat
  deriving DecidableEq, Repr

structure Output where
  groups : List Group
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.parent.isSome → ∃ g ∈ i.groups, g.id = i.parent.getD none
  post := fun i o => o.groups.length = i.groups.length ∧
                     (o.groups.contains { id := o.groups.last.id + 1, name := i.name, parent := i.parent }) ∧
                     (o.groups.contains g → g ∈ i.groups)

example : Spec.pre { groups := [{ id := 1, name := "root", parent := none }],
                     name := "subgroup", parent := some 1 } ∧
          Spec.post { groups := [{ id := 1, name := "root", parent := none }],
                      name := "subgroup", parent := some 1 }
                    { groups := [{ id := 1, name := "root", parent := none },
                                 { id := 2, name := "subgroup", parent := 1 }] } := by
  unfold Spec; decide
