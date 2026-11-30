import ContractForge
open ContractForge

-- 2.1.1.2.1.6/S1: The user record shall inherit all specified role(s) settings in the template when the user record is created from the user template
-- compiles: True · rejects_bad_example: True · checked: True

structure Role where
  name : String
  settings : String
  deriving DecidableEq, Repr

structure Input where
  template : String
  user     : String
  roles    : List Role
  deriving DecidableEq, Repr

structure Output where
  userRecord : String
  roles      : List Role
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.template ≠ "" ∧ i.user ≠ "" ∧ i.roles.Nodup
  post := fun i o => o.userRecord = i.template ∧
                     o.roles = i.roles

example : Spec.pre { template := "Admin", user := "newUser", roles := [{ name := "Admin", settings := "Setting1" }] } ∧
          Spec.post { template := "Admin", user := "newUser", roles := [{ name := "Admin", settings := "Setting1" }] }
                     { userRecord := "Admin", roles := [{ name := "Admin", settings := "Setting1" }] } := by
  unfold Spec; decide
