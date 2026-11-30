import ContractForge
open ContractForge

-- 5.5/R2: For returning customers, the system shall validate 'existing' credit card in system after each log in.
-- compiles: True · rejects_bad_example: True · checked: True

structure CreditCard where
  cardNumber : String
  expMonth  : Nat
  expYear   : Nat
  cvv       : Nat
  deriving DecidableEq, Repr

structure Customer where
  username : String
  creditCards : List CreditCard
  deriving DecidableEq, Repr

structure Input where
  customer : Customer
  username : String
  deriving DecidableEq, Repr

structure Output where
  customer : Customer
  validated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ ""
  post := fun i o => o.validated = true ↔
    ∃ cc ∈ i.customer.creditCards, cc.cardNumber ≠ "" ∧
    (10 ≤ cc.cardNumber.length ∧ cc.cardNumber.length ≤ 19 ∧
     1 ≤ cc.expMonth ∧ cc.expMonth ≤ 12 ∧
     2000 ≤ cc.expYear ∧
     100 ≤ cc.cvv)

example : Spec.pre { customer := { username := "john", creditCards := [{ cardNumber := "4111111111111111", expMonth := 12, expYear := 2023, cvv := 123 }] },
                     username := "john" } ∧
          Spec.post { customer := { username := "john", creditCards := [{ cardNumber := "4111111111111111", expMonth := 12, expYear := 2023, cvv := 123 }] },
                      username := "john" }
                    { customer := { username := "john", creditCards := [{ cardNumber := "4111111111111111", expMonth := 12, expYear := 2023, cvv := 123 }] },
                      validated := true } := by
  unfold Spec; decide
