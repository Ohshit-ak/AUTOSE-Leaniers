import ContractForge
open ContractForge

-- 2.5.10/S1: Systems supporting OM must be able to create and send messages for countermeasure administration requests.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  countermeasure : String
  quantity       : Nat
  recipient      : String
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  message : String
  quantity : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.countermeasure ≠ "" ∧ 0 < i.quantity
  post := fun i o => o.sent = true ∧
                     (o.message = "Countermeasure request sent successfully." ↔
                      i.quantity = 0) ∧
                     (o.message = "Countermeasure request failed to send." ↔
                      i.quantity > 0)

example : Spec.pre { countermeasure := "vaccine", quantity := 1, recipient := "hospital" } ∧ Spec.post { countermeasure := "vaccine", quantity := 1, recipient := "hospital" } { sent := true, message := "Countermeasure request failed to send.", quantity := 0 } := by
  unfold Spec; decide
