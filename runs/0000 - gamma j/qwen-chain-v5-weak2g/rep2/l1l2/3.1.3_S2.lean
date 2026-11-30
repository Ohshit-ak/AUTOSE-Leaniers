import ContractForge
open ContractForge

-- 3.1.3/S2: Customers will be able to register, log in, and log out of their accounts.

-- L0 spec

structure Account where
  username : String
  password : String
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  action   : String
  accounts : List Account
  deriving DecidableEq, Repr

structure Output where
  logged : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ ""
  post := fun i o => (o.logged = true ↔
    (i.action = "register" ∧ ∃ a ∈ i.accounts, a.username = i.username ∧ a.password = i.password) ∨
    (i.action = "login" ∧ ∃ a ∈ i.accounts, a.username = i.username ∧ a.password = i.password)) ∧
    (o.logged = false → o.message = "Invalid username or password.")

example : Spec.pre { username := "john", password := "pass123", action := "login", accounts := [{ username := "john", password := "pass123" }] } ∧ Spec.post { username := "john", password := "pass123", action := "login", accounts := [{ username := "john", password := "pass123" }] } { logged := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { logged := decide ((x.action = "register" ∧ ∃ a ∈ x.accounts, a.username = x.username ∧ a.password = x.password) ∨
    (x.action = "login" ∧ ∃ a ∈ x.accounts, a.username = x.username ∧ a.password = x.password)),
    message := if decide ((x.action = "register" ∧ ∃ a ∈ x.accounts, a.username = x.username ∧ a.password = x.password) ∨
      (x.action = "login" ∧ ∃ a ∈ x.accounts, a.username = x.username ∧ a.password = x.password)) = false then "Invalid username or password." else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
