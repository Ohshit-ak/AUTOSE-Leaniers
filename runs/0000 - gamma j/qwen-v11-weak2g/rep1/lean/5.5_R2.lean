import ContractForge
open ContractForge

-- 5.5/R2: For returning customers, the system shall validate 'existing' credit card in system after each log in.
-- compiles: False · rejects_bad_example: None · checked: False

structure CreditCard where
  number : String
  expMonth : Nat
  expYear : Nat
  cvv : Nat
  deriving DecidableEq, Repr

structure Customer where
  name : String
  creditCards : List CreditCard
  deriving DecidableEq, Repr

structure Input where
  customer : Customer
  deriving DecidableEq, Repr

structure Output where
  customer : Customer
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customer.creditCards.Nodup
  post := fun i o => o.accepted = true ↔
    ∃ cc ∈ i.customer.creditCards, cc.expMonth = 12 ∧ cc.expYear = 23

example : Spec.pre { customer := { name := "Alice", creditCards := [{ number := "1234567890123456", expMonth := 12, expYear := 23, cvv := 123 }] } } ∧
          Spec.post { customer := { name := "Alice", creditCards := [{ number := "1234567890123456", expMonth := 12, expYear := 23, cvv := 123 }] }, accepted := true } := by
  unfold Spec; decide
