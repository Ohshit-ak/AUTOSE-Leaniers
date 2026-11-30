import ContractForge
open ContractForge

-- 5.3/R1: The system shall validate credit cards against fraud.
-- compiles: False · rejects_bad_example: None · checked: False

structure CreditCard where
  number : String
  expiryMonth : Nat
  expiryYear : Nat
  cvv : String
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
                     (∀ c ∈ o.valid, c ∈ i.cards ∧ isFraudValid c) ∧
                     (∀ c ∈ o.invalid, c ∈ i.cards ∧ isFraudInvalid c)

def isFraudValid (c : CreditCard) : Bool :=
  c.cvv.length = 3 ∧
  c.cvv.toList.all Char.isDigit = true

def isFraudInvalid (c : CreditCard) : Bool :=
  c.cvv.length ≠ 3 ∨
  c.cvv.toList.any Char.isDigit = false

example : Spec.pre { cards := [{ number := "1234567890123456", expiryMonth := 12, expiryYear := 23, cvv := "123" },
                               { number := "6543210987654321", expiryMonth := 11, expiryYear := 22, cvv := "456" }] } ∧
          Spec.post { cards := [{ number := "1234567890123456", expiryMonth := 12, expiryYear := 23, cvv := "123" },
                                 { number := "6543210987654321", expiryMonth := 11, expiryYear := 22, cvv := "456" }] }
                    { valid := [{ number := "1234567890123456", expiryMonth := 12, expiryYear := 23, cvv := "123" }],
                      invalid := [{ number := "6543210987654321", expiryMonth := 11, expiryYear := 22, cvv := "456" }] } := by
  unfold Spec; decide
