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
    (i.cookie.isSome → true) ∧
    (i.cookie.isNone →
      (i.username = "customer" ∧ i.password = "pass" ∧ i.email = "customer@example.com") ∨
      (i.username = "customer" ∧ i.password = "wrong" ∧ i.email = "customer@example.com" →
        o.cookie = some "valid-cookie" ∧ o.loggedIn = false))) ∧
    (o.loggedIn = false ↔
      (i.username = "customer" ∧ i.password = "wrong" ∧ i.email = "customer@example.com" ∧ i.cookie.isNone))

example : Spec.pre { username := "customer", password := "pass", email := "customer@example.com", cookie := none } ∧
          Spec.post { username := "customer", password := "pass", email := "customer@example.com", cookie := none }
                    { loggedIn := true, cookie := some "valid-cookie" } := by
  unfold Spec; decide

example : Spec.pre { username := "customer", password := "wrong", email := "customer@example.com", cookie := none } ∧
          Spec.post { username := "customer", password := "wrong", email := "customer@example.com", cookie := none }
                    { loggedIn := false, cookie := some "invalid-cookie" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  cookie   : Option String
  loggedIn : Bool
  deriving DecidableEq, Repr

def AuthenticationContract : Contract Input Mid where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i m => (m.cookie.isSome → true) ∧
                     (m.cookie.isNone →
                       (i.username = "customer" ∧ i.password = "pass" ∧ i.email = "customer@example.com") ∨
                       (i.username = "customer" ∧ i.password = "wrong" ∧ i.email = "customer@example.com" →
                         m.cookie = some "valid-cookie" ∧ m.loggedIn = false))

def CookieHandlingContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.loggedIn = true ↔ m.cookie = some "valid-cookie") ∧
                     (o.loggedIn = false ↔ m.cookie = none)
