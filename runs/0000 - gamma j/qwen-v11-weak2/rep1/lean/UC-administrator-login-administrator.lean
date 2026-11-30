import ContractForge
open ContractForge

-- UC-administrator-login-administrator: Login Administrator: Login to an Administrator account with the system.
-- compiles: True · rejects_bad_example: False · checked: False

structure Account where
  username : String
  password : String
  email    : String
  role     : String
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  email    : String
  role     : String
  deriving DecidableEq, Repr

structure Output where
  loggedIn : Bool
  cookie   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.role = "Administrator"
  post := fun i o => o.loggedIn = true ∧
                     (o.cookie ≠ "" ↔ i.email ≠ "")

example : Spec.pre { username := "admin", password := "password", email := "admin@example.com", role := "Administrator" } ∧
          Spec.post { username := "admin", password := "password", email := "admin@example.com", role := "Administrator" }
                    { loggedIn := true, cookie := "cookie_value" } := by
  unfold Spec; decide
