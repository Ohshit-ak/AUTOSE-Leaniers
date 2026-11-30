import ContractForge
open ContractForge

-- Design Constraints/I1#9: The system admin only can able to create User Groups
-- compiles: True · rejects_bad_example: None · checked: False

structure UserGroup where
  name : String
  deriving DecidableEq, Repr

structure Input where
  admin : Bool
  name  : String
  deriving DecidableEq, Repr

structure Output where
  created : Bool
  group   : Option UserGroup
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.admin
  post := fun i o => (o.created = true ↔ o.group ≠ none) ∧
                     (o.created = false → o.group = none)

example : Spec.pre { admin := true, name := "AdminGroup" } ∧
          Spec.post { admin := true, name := "AdminGroup" }
                    { created := true, group := some { name := "AdminGroup" } } := by
  unfold Spec; decide
