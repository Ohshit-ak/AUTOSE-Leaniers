import ContractForge
open ContractForge

-- 5.5/R2: For returning customers, the system shall validate 'existing' credit card in system after each log in.
-- compiles: True · rejects_bad_example: True · checked: True

structure CreditCard where
  number : String
  expiry  : String
  cvv     : Nat
  deriving DecidableEq, Repr

structure Customer where
  name    : String
  cards   : List CreditCard
  deriving DecidableEq, Repr

structure Input where
  customer : Customer
  deriving DecidableEq, Repr

structure Output where
  validated : Bool
  message   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customer.cards.Nodup
  post := fun i o => (o.validated = true ↔
    ∃ cc ∈ i.customer.cards, cc.expiry.toList.all Char.isDigit = true ∧
    (cc.expiry.length = 4 →
      ∃ c ∈ i.customer.cards, c.number = cc.number &&
                              c.cvv = cc.cvv &&
                              c.expiry = cc.expiry)) ∧
    (o.validated = false → o.message = "No valid credit card found.")

example : Spec.pre { customer := { name := "Alice", cards := [{ number := "1234567890123456",
                                                                expiry := "1234",
                                                                cvv := 123 }] } } ∧
          Spec.post { customer := { name := "Alice", cards := [{ number := "1234567890123456",
                                                                 expiry := "1234",
                                                                 cvv := 123 }] } }
                    { validated := true, message := "" } := by
  unfold Spec; decide
