import ContractForge
open ContractForge

-- 5.3/R1: The system shall validate credit cards against fraud.
-- compiles: True · rejects_bad_example: True · checked: True

structure CreditCard where
  number : String
  cvv    : String
  expiry : String
  deriving DecidableEq, Repr

structure Input where
  card : CreditCard
  fraudDatabase : List CreditCard
  deriving DecidableEq, Repr

structure Output where
  isValid : Bool
  error   : String
  deriving DecidableEq, Repr

def validateCard (card : CreditCard) (fraudDatabase : List CreditCard) : Bool :=
  ∃ fraudCard ∈ fraudDatabase, fraudCard.number = card.number ∧ fraudCard.cvv = card.cvv

def Spec : Contract Input Output where
  pre  := fun i => i.card.number ≠ "" ∧ i.card.cvv ≠ "" ∧ i.card.expiry ≠ ""
  post := fun i o => o.isValid ↔ ¬ validateCard i.card i.fraudDatabase ∧
                      (o.error = "" ↔ validateCard i.card i.fraudDatabase)

example : Spec.pre { card := { number := "1234567890123456", cvv := "123", expiry := "12/23" },
                     fraudDatabase := [{ number := "1234567890123456", cvv := "123", expiry := "12/23" }] } ∧
          Spec.post { card := { number := "1234567890123456", cvv := "123", expiry := "12/23" },
                      fraudDatabase := [{ number := "1234567890123456", cvv := "123", expiry := "12/23" }] }
                    { isValid := false, error := "Card is fraudulent" } := by
  unfold Spec; decide
