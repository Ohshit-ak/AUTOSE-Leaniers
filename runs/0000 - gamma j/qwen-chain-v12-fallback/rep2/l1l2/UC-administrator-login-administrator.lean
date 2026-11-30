import ContractForge
open ContractForge

-- UC-administrator-login-administrator: Login Administrator: Login to an Administrator account with the system.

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
    i.username = "admin" ∧ i.password = "admin" ∧ i.email = "admin@example.com") ∧
    (o.loggedIn = false →
      (i.username = "admin" ∧ i.password ≠ "admin" ∧ i.email = "admin@example.com" →
        o.cookie = "reset_email_sent" ∧ o.loggedIn = false) ∧
      (i.username = "admin" ∧ i.password = "admin" ∧ i.email ≠ "admin@example.com" →
        o.cookie = "email_mismatch" ∧ o.loggedIn = false))

example : Spec.pre { username := "admin", password := "admin", email := "admin@example.com" } ∧ Spec.post { username := "admin", password := "admin", email := "admin@example.com" } { loggedIn := true, cookie := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { loggedIn := decide (x.username = "admin" ∧ x.password = "admin" ∧ x.email = "admin@example.com"),
    cookie := if x.username = "admin" ∧ x.password = "admin" ∧ x.email = "admin@example.com" then
      ""
    else if x.username = "admin" ∧ x.password ≠ "admin" ∧ x.email = "admin@example.com" then
      "reset_email_sent"
    else if x.username = "admin" ∧ x.password = "admin" ∧ x.email ≠ "admin@example.com" then
      "email_mismatch"
    else
      "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
