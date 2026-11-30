import ContractForge
open ContractForge

-- 4/R2: The solution should send alerts (e.g., email, SMS) to the user if the user chooses to whenever any action has been taken on the alert.
-- compiles: True · rejects_bad_example: True · checked: True

structure Alert where
  user   : String
  message: String
  sent   : Nat
  deriving DecidableEq, Repr

structure Input where
  user   : String
  message: String
  sent   : Nat
  action : String
  deriving DecidableEq, Repr

structure Output where
  user   : String
  message: String
  sent   : Nat
  alertSent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ "" ∧ i.message ≠ "" ∧ 0 < i.sent
  post := fun i o => o.alertSent = true ↔
    (i.action = "send" → o.sent = i.sent + 1) ∧
    (i.action = "send" → o.user = i.user) ∧
    (i.action = "send" → o.message = i.message)

example : Spec.pre { user := "user1", message := "Alert message", sent := 1, action := "send" } ∧
          Spec.post { user := "user1", message := "Alert message", sent := 1, action := "send" }
                    { user := "user1", message := "Alert message", sent := 2, alertSent := true } := by
  unfold Spec; decide
