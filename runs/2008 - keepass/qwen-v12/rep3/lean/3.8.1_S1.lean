import ContractForge
open ContractForge

-- 3.8.1/S1: When a user wants to delete an existing group/subgroup he can do this by selecting Delete group/subgroup from the edit menu.
-- compiles: True · rejects_bad_example: True · checked: True

structure Group where
  name : String
  deriving DecidableEq, Repr

structure Input where
  groups : List Group
  selected : String
  deriving DecidableEq, Repr

structure Output where
  groups : List Group
  succeeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected ≠ ""
  post := fun i o => (o.succeeded = true ↔
    ∃ g ∈ i.groups, g.name = i.selected) ∧
    o.groups = i.groups.filter (fun g => g.name ≠ i.selected)

example : Spec.pre { groups := [{ name := "Group1" }, { name := "Group2" }],
                     selected := "Group1" } ∧
          Spec.post { groups := [{ name := "Group1" }, { name := "Group2" }],
                      selected := "Group1" }
                    { groups := [{ name := "Group2" }], succeeded := true } := by
  unfold Spec; decide
