import ContractForge
open ContractForge

-- UC-sales-person-login-sales-person: Login Sales Person: Login to an account with the system.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  username : String
  password : String
  email    : String
  deriving DecidableEq, Repr

structure Output where
  loggedIn : Bool
  cookie   : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i o => (o.loggedIn = true ↔
    (i.cookie.isSome → i.cookie.getD "") ≠ "" ∧
    (i.cookie.isNone →
      ∃ attempt : Nat, attempt < 3 ∧
      (o.cookie = some "new-cookie" ∧
       o.loggedIn = true) ∨
      o.loggedIn = false))

example : Spec.pre { username := "salesperson", password := "password123", email := "sales@example.com" } ∧
          Spec.post { username := "salesperson", password := "password123", email := "sales@example.com" }
                    { loggedIn := true, cookie := some "new-cookie" } := by
  unfold Spec; decide
