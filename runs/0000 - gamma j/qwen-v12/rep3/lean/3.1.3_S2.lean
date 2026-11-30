import ContractForge
open ContractForge

-- 3.1.3/S2: Customers will be able to register, log in, and log out of their accounts.
-- compiles: False · rejects_bad_example: None · checked: False

structure Account where
  username : String
  password : String
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  action   : String
  deriving DecidableEq, Repr

structure Output where
  logged : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ ""
  post := fun i o =>
    (o.logged = true ↔
      (i.action = "register" ∧ ∃ a ∈ i.username, a.username = i.username ∧ a.password = i.password) ∨
      (i.action = "login" ∧ ∃ a ∈ i.username, a.username = i.username ∧ a.password = i.password)) ∧
    (o.logged = false ↔
      (i.action = "logout" ∧ o.logged = true) ∨
      (i.action = "login" ∧ o.logged = false) ∨
      (i.action = "register" ∧ o.logged = false)) ∧
    o.message = "Registration successful." ↔ o.logged = true ∧ i.action = "register" ∧ o.logged = true ∧ o.username = i.username ∧ o.password = i.password ∧ o.logged = true ∧ o.message = "Login successful." ↔ o.logged = true ∧ i.action = "login" ∧ o.logged = true ∧ o.username = i.username ∧ o.password = i.password ∧ o.logged = false ∧ o.message = "Logout successful." ↔ o.logged = false ∧ i.action = "logout" ∧ o.logged = false ∧ o.message = "You are not logged in." ↔ o.logged = false ∧ (i.action = "login" ∨ i.action = "logout")

example : Spec.pre { username := "john", password := "pass123", action := "register" } ∧
          Spec.post { username := "john", password := "pass123", action := "register" }
                    { logged := true, message := "Registration successful." } := by
  unfold Spec; decide

example : Spec.pre { username := "john", password := "pass123", action := "login" } ∧
          Spec.post { username := "john", password := "pass123", action := "login" }
                    { logged := true, message := "Login successful." } := by
  unfold Spec; decide

example : Spec.pre { username := "john", password := "pass123", action := "logout" } ∧
          Spec.post { username := "john", password := "pass123", action := "logout" }
                    { logged := false, message := "Logout successful." } := by
  unfold Spec; decide

example : Spec.pre { username := "john", password := "pass123", action := "login" } ∧
          Spec.post { username := "john", password := "pass123", action := "login" }
                    { logged := false, message := "You are not logged in." } := by
  unfold Spec; decide
