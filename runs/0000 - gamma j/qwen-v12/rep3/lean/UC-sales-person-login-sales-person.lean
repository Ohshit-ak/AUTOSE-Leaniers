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
    (i.cookie.isSome → i.cookie.getD "" = o.cookie.getD "") ∧
    (i.cookie.isNone → o.cookie = none)) ∧
    (o.loggedIn = false →
      (i.cookie.isSome → o.cookie = none) ∧
      (i.cookie.isNone →
        o.email = i.email ∧
        (o.loggedIn = false ↔
          (i.password ≠ i.email.toList.map fun c => if c.isDigit then c else '0'))))

example : Spec.pre { username := "salesperson", password := "password123", email := "salesperson@example.com" } ∧
          Spec.post { username := "salesperson", password := "password123", email := "salesperson@example.com" }
                    { loggedIn := true, cookie := some "cookie123" } := by
  unfold Spec; decide

example : Spec.pre { username := "salesperson", password := "wrongpassword", email := "salesperson@example.com" } ∧
          Spec.post { username := "salesperson", password := "wrongpassword", email := "salesperson@example.com" }
                    { loggedIn := false, cookie := none, email := "salesperson@example.com" } := by
  unfold Spec; decide
