import ContractForge
open ContractForge

-- 3.6.1/S2: The user can create a new group or subgroups into an existing group.
-- compiles: True · rejects_bad_example: True · checked: True

structure Group where
  name    : String
  parent  : Option Nat
  deriving DecidableEq, Repr

structure Input where
  name    : String
  parent  : Option Nat
  id      : Nat
  deriving DecidableEq, Repr

structure Output where
  name    : String
  parent  : Option Nat
  id      : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ ""
  post := fun i o => o.name = i.name ∧
                     o.parent = i.parent ∧
                     (o.id = i.id + 1)

example : Spec.pre { name := "New Group", parent := none, id := 0 } ∧
          Spec.post { name := "New Group", parent := none, id := 0 }
                    { name := "New Group", parent := none, id := 1 } := by
  unfold Spec; decide
