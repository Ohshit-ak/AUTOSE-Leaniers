import ContractForge
open ContractForge

-- UC-administrator-login-administrator: Login Administrator: Login to an Administrator account with the system.

-- L0 spec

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
                     (o.cookie ≠ "" ↔ i.role = "Administrator") ∧
                     o.cookie = "session-cookie-for-" ++ i.username

example : Spec.pre { username := "admin", password := "pass", email := "admin@example.com", role := "Administrator" } ∧
          Spec.post { username := "admin", password := "pass", email := "admin@example.com", role := "Administrator" }
                    { loggedIn := true, cookie := "session-cookie-for-admin" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { loggedIn := true,
    cookie := "session-cookie-for-" ++ x.username }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
