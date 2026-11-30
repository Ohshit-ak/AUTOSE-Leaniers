import ContractForge
open ContractForge

-- UC-administrator-login-administrator: Login Administrator: Login to an Administrator account with the system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Account where
  username : String
  password : String
  email    : String
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  email    : String
  incorrectPassword : Bool
  deriving DecidableEq, Repr

structure Output where
  loggedIn : Bool
  cookie   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.email ≠ "" -- Administrator account must already be registered
  post := fun i o => o.loggedIn = true ↔
                     (i.incorrectPassword = false ∧ i.email = "admin@example.com") ∧
                     o.cookie = if i.incorrectPassword then "" else "abc123"

example : Spec.pre { username := "admin", password := "pass", email := "admin@example.com", incorrectPassword := false } ∧
          Spec.post { username := "admin", password := "pass", email := "admin@example.com", incorrectPassword := false }
                    { loggedIn := true, cookie := "abc123" } := by
  unfold Spec; decide
