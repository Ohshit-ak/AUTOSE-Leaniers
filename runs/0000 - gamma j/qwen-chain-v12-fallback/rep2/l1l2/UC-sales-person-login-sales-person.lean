import ContractForge
open ContractForge

-- UC-sales-person-login-sales-person: Login Sales Person: Login to an account with the system.

-- L0 spec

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
    i.username = "registered_username" ∧ i.password = "registered_password" ∧
    i.email = "registered_email") ∧
    (o.loggedIn = false → o.cookie = some "session_cookie")

example : Spec.pre { username := "john_doe", password := "password123", email := "john@example.com" } ∧ Spec.post { username := "john_doe", password := "password123", email := "john@example.com" } { loggedIn := false, cookie := some "session_cookie" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { loggedIn := decide (x.username = "registered_username" ∧ x.password = "registered_password" ∧
    x.email = "registered_email"),
    cookie := if x.username = "registered_username" ∧ x.password = "registered_password" ∧
      x.email = "registered_email" then none else some "session_cookie" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
