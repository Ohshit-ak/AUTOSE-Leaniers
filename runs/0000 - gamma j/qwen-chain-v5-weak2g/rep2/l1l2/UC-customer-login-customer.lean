import ContractForge
open ContractForge

-- UC-customer-login-customer: Login Customer: Login to a customer account with the system.

-- L0 spec

structure Input where
  username : String
  password : String
  email    : String
  cookie   : Option String
  deriving DecidableEq, Repr

structure Output where
  loggedIn : Bool
  cookie   : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i o => (o.loggedIn = true ↔
    (i.username = "customer" ∧ i.password = "password" ∧
     i.email = "customer@example.com")) ∧
    (o.cookie = some "session-cookie" ↔
     i.cookie.isNone) ∧
    (o.cookie = i.cookie ↔
     i.username ≠ "customer" ∨
     i.password ≠ "password" ∨
     i.email ≠ "customer@example.com")

example : Spec.pre { username := "customer", password := "password", email := "customer@example.com", cookie := none } ∧
          Spec.post { username := "customer", password := "password", email := "customer@example.com", cookie := none }
                    { loggedIn := true, cookie := some "session-cookie" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩
