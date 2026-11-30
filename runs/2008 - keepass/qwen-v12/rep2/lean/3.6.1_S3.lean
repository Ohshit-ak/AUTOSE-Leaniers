import ContractForge
open ContractForge

-- 3.6.1/S3: When creating a group/subgroup the user must select a name and then he can add entries into it.
-- compiles: True · rejects_bad_example: True · checked: True

structure Entry where
  name : String
  deriving DecidableEq, Repr

structure Group where
  name : String
  entries : List Entry
  deriving DecidableEq, Repr

structure Input where
  groupName : String
  entriesToAdd : List Entry
  deriving DecidableEq, Repr

structure Output where
  group : Group
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.groupName ≠ ""
  post := fun i o => o.group.name = i.groupName ∧
                     o.group.entries = i.entriesToAdd

example : Spec.pre { groupName := "New Group", entriesToAdd := [] } ∧
          Spec.post { groupName := "New Group", entriesToAdd := [] }
                    { group := { name := "New Group", entries := [] } } := by
  unfold Spec; decide
