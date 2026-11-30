import ContractForge
open ContractForge

-- Design Constraints/I1#9: The system admin only can able to create User Groups
-- compiles: True · rejects_bad_example: None · checked: True

structure UserGroup where
  name : String
  deriving DecidableEq, Repr

structure User where
  name : String
  groups : List UserGroup
  deriving DecidableEq, Repr

structure Admin where
  name : String
  groups : List UserGroup
  deriving DecidableEq, Repr

structure Input where
  admin : Admin
  name  : String
  groups : List UserGroup
  deriving DecidableEq, Repr

structure Output where
  name  : String
  groups : List UserGroup
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.admin.name ≠ "" ∧ i.groups.length = 0
  post := fun i o => o.name = i.name ∧ o.groups = i.admin.groups

example : Spec.pre { admin := { name := "admin1", groups := [{ name := "group1" }] }, name := "newGroup", groups := [] } ∧ Spec.post { admin := { name := "admin1", groups := [{ name := "group1" }] }, name := "newGroup", groups := [] } { name := "newGroup", groups := [{ name := "group1" }] } := by
  unfold Spec; decide
