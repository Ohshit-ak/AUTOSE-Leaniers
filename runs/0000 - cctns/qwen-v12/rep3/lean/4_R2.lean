import ContractForge
open ContractForge

-- 4/R2: The solution should send alerts (e.g., email, SMS) to the user if the user chooses to whenever any action has been taken on the alert.
-- compiles: False · rejects_bad_example: None · checked: False

structure Alert where
  id     : Nat
  user   : String
  action : String
  sent   : Bool
  deriving DecidableEq, Repr

structure Input where
  alerts : List Alert
  user   : String
  action : String
  deriving DecidableEq, Repr

structure Output where
  alerts : List Alert
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ ""
  post := fun i o => (o.alerts.length = i.alerts.length ∧
    ∀ a ∈ o.alerts, a.id = i.alerts.find? (·.user = a.user ∧ ·.action = a.action).get.id ∧
    a.sent = true) ↔
    ∃ a ∈ i.alerts, a.user = i.user ∧ a.action = i.action ∧ a.sent = false

example : Spec.pre { alerts := [{ id := 1, user := "user1", action := "login", sent := false }],
                     user := "user1", action := "login" } ∧
          Spec.post { alerts := [{ id := 1, user := "user1", action := "login", sent := false }],
                      user := "user1", action := "login" }
                    { alerts := [{ id := 1, user := "user1", action := "login", sent := true }] } := by
  unfold Spec; decide
