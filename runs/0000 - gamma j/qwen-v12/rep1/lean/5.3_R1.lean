import ContractForge
open ContractForge

-- 5.3/R1: The system shall validate credit cards against fraud.
-- compiles: False · rejects_bad_example: None · checked: False

structure CreditCard where
  number : String
  expMonth : Nat
  expYear : Nat
  cvv : Nat
  deriving DecidableEq, Repr

structure Input where
  cards : List CreditCard
  deriving DecidableEq, Repr

structure Output where
  valid : List CreditCard
  invalid : List CreditCard
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cards.Nodup
  post := fun i o => o.valid.length + o.invalid.length = i.cards.length ∧
                     (∀ c ∈ o.valid, c.expMonth < 13 ∧ 2000 < c.expYear ∧ c.cvv < 1000) ∧
                     (∀ c ∈ o.invalid, ¬(c.expMonth < 13 ∧ 2000 < c.expYear ∧ c.cvv < 1000))

example : Spec.pre { cards := [{ number := "1234567890123456", expMonth := 12, expYear := 2025, cvv := 123 },
                               { number := "6543210987654321", expMonth := 1, expYear := 2026, cvv := 321 }] } ∧
          Spec.post { cards := [{ number := "1234567890123456", expMonth := 12, expYear := 2025, cvv := 123 },
                                { number := "6543210987654321", expMonth := 1, expYear := 2026, cvv := 321 }] }
                    { valid := [{ number := "1234567890123456", expMonth := 12, expYear := 2025, cvv := 123 }],
                      invalid := [{ number := "6543210987654321", expMonth := 1, expYear := 2026, cvv := 321 }] } := by
  unfold Spec; decide
