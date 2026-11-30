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
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.countermeasure ≠ "" ∧ 0 < i.quantity
  post := fun i o => o.sent = true ↔
    -- IMPL: Simple message creation and sending
    (i.countermeasure.length ≤ 50 ∧ i.recipient.length ≤ 100 ∧ 1 ≤ i.quantity)

example : Spec.pre { countermeasure := "vaccine", quantity := 1000, recipient := "hospital" } ∧
          Spec.post { countermeasure := "vaccine", quantity := 1000, recipient := "hospital" }
                    { sent := true } := by
  unfold Spec; decide
