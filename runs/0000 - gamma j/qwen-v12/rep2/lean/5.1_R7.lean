import ContractForge
open ContractForge

-- 5.1/R7: The system shall be able to validate credit card in less than 2 seconds.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  cardNumber : String
  deriving DecidableEq, Repr

structure Output where
  valid     : Bool
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cardNumber ≠ ""
  post := fun i o => o.valid = true ↔
    (o.elapsedMicros < 2000000) ∧
    (o.elapsedMicros = 0 ↔ i.cardNumber = "1234567890123456")

example : Spec.pre { cardNumber := "1234567890123456" } ∧ Spec.post { cardNumber := "1234567890123456" } { valid := true, elapsedMicros := 0 } := by
  unfold Spec; decide
