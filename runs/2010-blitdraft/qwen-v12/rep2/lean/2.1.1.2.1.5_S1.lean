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
  users     : List User
  template  : Option User
  deriving DecidableEq, Repr

structure Output where
  users     : List User
  newUsers  : List User
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.template.isNone ∨ i.users.Nodup
  post := fun i o => o.users = i.users ∧
                     o.newUsers.length = (i.template.getD { username := "", password := "", email := "", role := "" }).isSome + i.users.count (·.username ≠ i.template.getD { username := "", password := "", email := "", role := "" }.username)

example : Spec.pre { users := [{ username := "user1", password := "pass1", email := "user1@example.com", role := "admin" }],
                     template := some { username := "user2", password := "pass2", email := "user2@example.com", role := "user" } } ∧
          Spec.post { users := [{ username := "user1", password := "pass1", email := "user1@example.com", role := "admin" }],
                      template := some { username := "user2", password := "pass2", email := "user2@example.com", role := "user" } }
                    { users := [{ username := "user1", password := "pass1", email := "user1@example.com", role := "admin" }],
                      newUsers := [{ username := "user2", password := "pass2", email := "user2@example.com", role := "user" }] } := by
  unfold Spec; decide
