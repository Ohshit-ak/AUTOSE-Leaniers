import ContractForge
open ContractForge

-- 4/R2: The solution should send alerts (e.g., email, SMS) to the user if the user chooses to whenever any action has been taken on the alert.
-- compiles: False · rejects_bad_example: None · checked: False

structure Alert where
  user    : String
  message : String
  sent    : Bool
  deriving DecidableEq, Repr

structure Input where
  user    : String
  message : String
  sent    : Bool
  action  : String
  deriving DecidableEq, Repr

structure Output where
  user    : String
  message : String
  sent    : Bool
  action  : String
  alerts  : List Alert
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sent = false
  post := fun i o => (o.sent = true ↔
    ∃ a ∈ o.alerts, a.user = i.user ∧ a.message = i.message ∧ a.sent = false) ∧
    o.user = i.user ∧ o.message = i.message ∧ o.sent = true ∧
    o.action = i.action ∧
    (∀ a ∈ o.alerts, a.user = i.user → a.message = i.message → a.sent = true)

example : Spec.pre { user := "alice", message := "Action completed", sent := false,
                     action := "update" } ∧
          Spec.post { user := "alice", message := "Action completed", sent := false,
                      action := "update" }
                    { user := "alice", message := "Action completed", sent := true,
                      action := "update", alerts := [{ user := "alice", message := "Action completed", sent := true }] } := by
  unfold Spec; decide
