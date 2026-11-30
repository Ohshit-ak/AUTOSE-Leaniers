import ContractForge
open ContractForge

-- 3.1.3/S2: Customers will be able to register, log in, and log out of their accounts.
-- compiles: True · rejects_bad_example: None · checked: False

structure Account where
  username : String
  password : String
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  logged_in : Bool
  failed_attempts : Nat
  accounts : List Account
  deriving DecidableEq, Repr

structure Output where
  logged_in : Bool
  failed_attempts : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.accounts.Nodup ∧
               (i.logged_in = false ∨
                ∃ a ∈ i.accounts, a.username = i.username ∧ a.password = i.password)
  post := fun i o => o.logged_in ↔
    (i.logged_in = true ∧
     ∃ a ∈ i.accounts, a.username = i.username ∧ a.password = i.password) ∨
    (i.logged_in = false ∧
     o.failed_attempts = i.failed_attempts + 1 ∧
     o.failed_attempts ≤ 5)

example : Spec.pre { username := "test", password := "pass", logged_in := false, failed_attempts := 0, accounts := [{ username := "test", password := "pass" }] } ∧ Spec.post { username := "test", password := "pass", logged_in := false, failed_attempts := 0, accounts := [{ username := "test", password := "pass" }] } { logged_in := true, failed_attempts := 1 } := by
  unfold Spec; decide
