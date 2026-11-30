import ContractForge
open ContractForge

-- UC-administrator-login-administrator: Login Administrator: Login to an Administrator account with the system.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { loggedIn := x.incorrectPassword = false ∧ x.email = "admin@example.com", cookie := if x.incorrectPassword then "" else "abc123" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
