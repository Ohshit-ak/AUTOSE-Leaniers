import ContractForge
open ContractForge

-- 5.3/R5: The system shall detect consecutive failed login attempts.

-- L0 spec

structure Account where
  username : String
  password : String
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Input where
  accounts : List Account
  username : String
  password : String
  deriving DecidableEq, Repr

structure Output where
  accounts : List Account
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ ""
  post := fun i o =>
    (o.accepted = true ↔
      ∃ a ∈ i.accounts, a.username = i.username ∧
      (a.password = i.password ∧ a.failedAttempts = 0)) ∧
    (o.accepted = false →
      ∃ a ∈ i.accounts, a.username = i.username ∧
      (a.password ≠ i.password ∨ a.failedAttempts > 0) ∧
      (o.accounts = i.accounts ∧
       ∀ a ∈ o.accounts, a.failedAttempts = if a.username = i.username then a.failedAttempts + 1 else a.failedAttempts))

example : Spec.pre { accounts := [{ username := "user1", password := "pw1", failedAttempts := 0 }], username := "user1", password := "pw1" } ∧ Spec.post { accounts := [{ username := "user1", password := "pw1", failedAttempts := 0 }], username := "user1", password := "pw1" } { accounts := [{ username := "user1", password := "pw1", failedAttempts := 0 }], accepted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { accounts := x.accounts,
    accepted := decide (∃ a ∈ x.accounts, a.username = x.username ∧
      (a.password = x.password ∧ a.failedAttempts = 0)) }
