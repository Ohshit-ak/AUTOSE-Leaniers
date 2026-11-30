import ContractForge
open ContractForge

-- 2.1.1.2.1.5/S1: The user shall be able to create/add a new user manually or from a template.
-- compiles: False · rejects_bad_example: None · checked: False

structure User where
  username : String
  password : String
  email    : String
  role     : String
  deriving DecidableEq, Repr

structure Input where
  users : List User
  template : Option User
  deriving DecidableEq, Repr

structure Output where
  users : List User
  newUser : User
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.template.isNone ∨ i.users.Nodup
  post := fun i o => o.users = i.users ++ [o.newUser] ∧
                     (o.newUser.username = i.template.getD { username := "", password := "", email := "", role := "" }.username ∧
                      o.newUser.password = i.template.getD { username := "", password := "", email := "", role := "" }.password ∧
                      o.newUser.email = i.template.getD { username := "", password := "", email := "", role := "" }.email ∧
                      o.newUser.role = i.template.getD { username := "", password := "", email := "", role := "" }.role) ∨
                     (o.newUser.username ≠ "" ∧ o.newUser.password ≠ "" ∧ o.newUser.email ≠ "" ∧ o.newUser.role ≠ "" ∧
                      o.newUser ∉ i.users)

example : Spec.pre { users := [{ username := "user1", password := "pass1", email := "email1", role := "admin" }],
                     template := none } ∧
          Spec.post { users := [{ username := "user1", password := "pass1", email := "email1", role := "admin" }],
                      template := none }
                    { users := [{ username := "user1", password := "pass1", email := "email1", role := "admin" }],
                      newUser := { username := "user2", password := "pass2", email := "email2", role := "user" } } := by
  unfold Spec; decide

example : Spec.pre { users := [{ username := "user1", password := "pass1", email := "email1", role := "admin" }],
                     template := some { username := "user2", password := "pass2", email := "email2", role := "user" } } ∧
          Spec.post { users := [{ username := "user1", password := "pass1", email := "email1", role := "admin" }],
                      template := some { username := "user2", password := "pass2", email := "email2", role := "user" } }
                    { users := [{ username := "user1", password := "pass1", email := "email1", role := "admin" },
                                { username := "user2", password := "pass2", email := "email2", role := "user" }],
                      newUser := { username := "user2", password := "pass2", email := "email2", role := "user" } } := by
  unfold Spec; decide
