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

-- L1 architecture (mode=chain, success=False)

structure Mid where
  account : Option Account
  failedAttempts : Nat
  accounts : List Account
  username : String
  password : String
  deriving DecidableEq, Repr

def AuthenticationContract : Contract Input Mid where
  pre  := fun i => i.username ≠ ""
  post := fun i m => (m.account = some (i.accounts.find? fun a => a.username = i.username) ∧
    m.failedAttempts = if m.account = some (i.accounts.find? fun a => a.username = i.username) then
                        if m.account.get!.password = i.password then 0 else m.account.get!.failedAttempts + 1
                       else 0 ∧
    m.account = none →
    i.accounts = i.accounts ∧
    ∀ a ∈ i.accounts, a.failedAttempts = a.failedAttempts) ∧ m.accounts = i.accounts ∧ m.username = i.username ∧ m.password = i.password

def UpdateAccountContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.accepted = false →
    m.account = some (m.accounts.find? fun a => a.username = m.username) ∧
    (m.account.get!.password ≠ m.password ∨ m.account.get!.failedAttempts > 0) ∧
    o.accounts = m.accounts ∧
    ∀ a ∈ o.accounts, a.failedAttempts = if a.username = m.username then a.failedAttempts + 1 else a.failedAttempts
    o.accepted = true →
    m.account = some (m.accounts.find? fun a => a.username = m.username) ∧
    m.account.get!.password = m.password ∧ m.account.get!.failedAttempts = 0 ∧
    o.accounts = m.accounts


