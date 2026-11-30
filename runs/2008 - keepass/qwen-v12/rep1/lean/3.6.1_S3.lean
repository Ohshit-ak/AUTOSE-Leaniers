import ContractForge
open ContractForge

-- 3.6.1/S3: When creating a group/subgroup the user must select a name and then he can add entries into it.
-- compiles: True · rejects_bad_example: True · checked: True

structure Group where
  name    : String
  entries : List String
  deriving DecidableEq, Repr

structure Input where
  groupName : String
  entries   : List String
  deriving DecidableEq, Repr

structure Output where
  group     : Group
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.groupName ≠ ""
  post := fun i o => o.group.name = i.groupName ∧
                     o.group.entries = i.entries

example : Spec.pre { groupName := "New Group", entries := ["Entry1", "Entry2"] } ∧
          Spec.post { groupName := "New Group", entries := ["Entry1", "Entry2"] }
                     { group := { name := "New Group", entries := ["Entry1", "Entry2"] } } := by
  unfold Spec; decide
