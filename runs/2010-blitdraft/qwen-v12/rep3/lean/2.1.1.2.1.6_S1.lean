import ContractForge
open ContractForge

-- 2.1.1.2.1.6/S1: The user record shall inherit all specified role(s) settings in the template when the user record is created from the user template
-- compiles: True · rejects_bad_example: None · checked: True

structure Role where
  name : String
  settings : String
  deriving DecidableEq, Repr

structure User where
  name : String
  roles : List Role
  deriving DecidableEq, Repr

structure Input where
  templateUser : User
  newRoles     : List Role
  deriving DecidableEq, Repr

structure Output where
  newUser : User
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.newUser.name = i.templateUser.name ∧
                     o.newUser.roles = i.templateUser.roles ++ i.newRoles

example : Spec.pre { templateUser := { name := "user1", roles := [{ name := "role1", settings := "setting1" }] },
                     newRoles := [{ name := "role2", settings := "setting2" }] } ∧
          Spec.post { templateUser := { name := "user1", roles := [{ name := "role1", settings := "setting1" }] },
                      newRoles := [{ name := "role2", settings := "setting2" }] }
                     { newUser := { name := "user1", roles := [{ name := "role1", settings := "setting1" }, { name := "role2", settings := "setting2" }] } } := by
  unfold Spec; decide
