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
  cookie   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i o => (o.loggedIn = true ↔
    (i.username = "registeredUsername" ∧ i.password = "registeredPassword" ∧
     i.email = "registeredEmail")) ∧
    (o.loggedIn = false →
     (i.username = "registeredUsername" ∧ i.password ≠ "registeredPassword" ∧
      o.cookie = "emailVerificationCookie"))

example : Spec.pre { username := "registeredUsername", password := "registeredPassword", email := "registeredEmail" } ∧
          Spec.post { username := "registeredUsername", password := "registeredPassword", email := "registeredEmail" }
                    { loggedIn := true, cookie := "systemGeneratedCookie" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { loggedIn := decide ((x.username = "registeredUsername" ∧ x.password = "registeredPassword" ∧ x.email = "registeredEmail")),
    cookie := if x.username = "registeredUsername" ∧ x.password = "registeredPassword" ∧ x.email = "registeredEmail" then "systemGeneratedCookie" else "emailVerificationCookie" }
