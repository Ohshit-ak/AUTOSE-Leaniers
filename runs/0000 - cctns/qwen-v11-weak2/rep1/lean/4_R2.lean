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
  alert  : Alert
  action : String
  deriving DecidableEq, Repr

structure Output where
  alert  : Alert
  sent   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ "" ∧ i.message ≠ "" ∧ i.alert.sent = 0
  post := fun i o => o.sent = i.alert.sent + 1 ∧
                     o.alert.message = i.message ∧
                     o.alert.user = i.user ∧
                     (o.alert.sent = 0 ↔ i.action ∈ ["create", "update", "delete"])

example : Spec.pre { user := "john", message := "Alert created", alert := { user := "john", message := "Alert created", sent := 0 }, action := "" } ∧ Spec.post { user := "john", message := "Alert created", alert := { user := "john", message := "Alert created", sent := 0 }, action := "" } { alert := { user := "john", message := "Alert created", sent := 1 }, sent := 1 } := by
  unfold Spec; decide
