import ContractForge
open ContractForge

-- UC-customer-login-customer: Login Customer: Login to a customer account with the system.

-- L0 spec

structure Account where
  username : String
  password : String
  email    : String
  deriving DecidableEq, Repr

structure Input where
  accounts : List Account
  username : String
  password : String
  cookie   : Option String
  deriving DecidableEq, Repr

structure Output where
  logged   : Bool
  cookie   : String
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.cookie = none
  post := fun i o =>
    o.logged = true ↔
    ∃ a ∈ i.accounts, a.username = i.username ∧ a.password = i.password ∧
    (o.message = "Login successful." ↔ o.logged = true) ∧
    (o.message = "Please check your email for a reset link." ↔ o.logged = false)

example : Spec.pre { accounts := [{ username := "john", password := "pass123", email := "john@example.com" }],
                     username := "john", password := "pass123", cookie := none } ∧
          Spec.post { accounts := [{ username := "john", password := "pass123", email := "john@example.com" }],
                      username := "john", password := "pass123", cookie := none }
                    { logged := true, cookie := "session123", message := "Login successful." } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { logged := decide (x.accounts.any (fun a => a.username = x.username ∧ a.password = x.password)),
    cookie := "",
    message := if x.accounts.any (fun a => a.username = x.username ∧ a.password = x.password) then "Login successful."
                else "Please check your email for a reset link." }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
