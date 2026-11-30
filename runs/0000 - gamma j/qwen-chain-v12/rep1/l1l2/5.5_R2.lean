import ContractForge
open ContractForge

-- 5.5/R2: For returning customers, the system shall validate 'existing' credit card in system after each log in.

-- L0 spec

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

-- L1 architecture (mode=chain, success=False)

structure Mid where
  found : CreditCard
  deriving DecidableEq, Repr

def FindValidCardContract : Contract Input Mid where
  pre  := fun i => i.customer.cards.Nodup
  post := fun i m => m.found.expiry.toList.all Char.isDigit = true ∧
                     (m.found.expiry.length = 4 →
                       ∃ c ∈ i.customer.cards, c.number = m.found.number &&
                                               c.cvv = m.found.cvv &&
                                               c.expiry = m.found.expiry)

def ValidateCardContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.validated = true ↔
    ∃ cc ∈ m.found, cc.expiry.toList.all Char.isDigit = true ∧
    (cc.expiry.length = 4 →
      ∃ c ∈ m.found, c.number = cc.number &&
                              c.cvv = cc.cvv &&
                              c.expiry = cc.expiry)) ∧
    (o.validated = false → o.message = "No valid credit card found.")
