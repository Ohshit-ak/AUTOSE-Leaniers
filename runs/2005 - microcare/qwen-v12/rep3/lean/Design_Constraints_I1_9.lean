import ContractForge
open ContractForge

-- Design Constraints/I1#9: The system admin only can able to create User Groups
-- compiles: True · rejects_bad_example: False · checked: False

structure UserGroup where
  name : String
  deriving DecidableEq, Repr

structure User where
  username : String
  password : String
  group : Option UserGroup
  deriving DecidableEq, Repr

structure Admin where
  username : String
  password : String
  deriving DecidableEq, Repr

structure Input where
  admin : Admin
  group : UserGroup
  deriving DecidableEq, Repr

structure Output where
  created : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.created = true ↔
    i.admin.username = "admin" ∧ i.admin.password = "password" ∧
    i.group.name ≠ "")

example : Spec.pre { admin := { username := "admin", password := "password" },
                     group := { name := "Group1" } } ∧
          Spec.post { admin := { username := "admin", password := "password" },
                      group := { name := "Group1" } }
                    { created := true } := by
  unfold Spec; decide
