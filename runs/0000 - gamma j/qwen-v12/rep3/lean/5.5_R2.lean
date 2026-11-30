import ContractForge
open ContractForge

-- 5.5/R2: For returning customers, the system shall validate 'existing' credit card in system after each log in.
-- compiles: False · rejects_bad_example: None · checked: False

structure CreditCard where
  number : String
  expiry  : String
  cvv     : String
  deriving DecidableEq, Repr

structure Customer where
  id         : Nat
  creditCards : List CreditCard
  deriving DecidableEq, Repr

structure Input where
  customer : Customer
  deriving DecidableEq, Repr

structure Output where
  customer : Customer
  validated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customer.id ≠ 0
  post := fun i o => o.customer = i.customer ∧
                     (o.validated = true ↔
                      ∃ cc ∈ i.customer.creditCards, cc.number = i.customer.creditCards[0].number)

example : Spec.pre { customer := { id := 1, creditCards := [{ number := "1234567890123456", expiry := "12/24", cvv := "123" }] } } ∧
          Spec.post { customer := { id := 1, creditCards := [{ number := "1234567890123456", expiry := "12/24", cvv := "123" }] }, validated := true } := by
  unfold Spec; decide
