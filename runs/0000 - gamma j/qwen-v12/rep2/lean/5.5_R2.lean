import ContractForge
open ContractForge

-- 5.5/R2: For returning customers, the system shall validate 'existing' credit card in system after each log in.
-- compiles: True · rejects_bad_example: True · checked: True

structure CreditCard where
  number : String
  expDate : String
  cvv : Nat
  deriving DecidableEq, Repr

structure Input where
  cards : List CreditCard
  number : String
  expDate : String
  cvv : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cards.Nodup ∧ i.number ≠ "" ∧ i.expDate ≠ "" ∧ 0 < i.cvv
  post := fun i o => o.valid = true ↔
    ∃ c ∈ i.cards, c.number = i.number ∧ c.expDate = i.expDate ∧ c.cvv = i.cvv

example : Spec.pre { cards := [{ number := "1234567890123456", expDate := "12/23", cvv := 123 }],
                     number := "1234567890123456", expDate := "12/23", cvv := 123 } ∧
          Spec.post { cards := [{ number := "1234567890123456", expDate := "12/23", cvv := 123 }],
                      number := "1234567890123456", expDate := "12/23", cvv := 123 }
                    { valid := true } := by
  unfold Spec; decide
