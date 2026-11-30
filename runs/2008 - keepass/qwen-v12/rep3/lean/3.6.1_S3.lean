import ContractForge
open ContractForge

-- 3.6.1/S3: When creating a group/subgroup the user must select a name and then he can add entries into it.
-- compiles: True · rejects_bad_example: True · checked: True

structure Group where
  name   : String
  entries : List String
  deriving DecidableEq, Repr

structure Input where
  name : String
  entries : List String
  deriving DecidableEq, Repr

structure Output where
  group : Group
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ ""
  post := fun i o => o.group.name = i.name ∧
                     o.group.entries = i.entries

example : Spec.pre { name := "My Group", entries := ["Entry 1", "Entry 2"] } ∧
          Spec.post { name := "My Group", entries := ["Entry 1", "Entry 2"] }
                    { group := { name := "My Group", entries := ["Entry 1", "Entry 2"] } } := by
  unfold Spec; decide
