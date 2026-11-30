import ContractForge
open ContractForge

-- 5.3/R1: The system shall validate credit cards against fraud.

-- L0 spec

structure CreditCard where
  number : String
  cvv    : String
  expiry : String
  deriving DecidableEq, Repr

structure Input where
  cards : List CreditCard
  deriving DecidableEq, Repr

structure Output where
  valid : List CreditCard
  fraud : List CreditCard
  deriving DecidableEq, Repr

def isFraud (card : CreditCard) : Bool :=
  card.cvv.length = 3 ∧ card.expiry.length = 4 ∧
  card.expiry.toList.all Char.isDigit = true ∧
  card.cvv.toList.all Char.isDigit = true

def Spec : Contract Input Output where
  pre  := fun i => i.cards.Nodup
  post := fun i o => o.valid.length + o.fraud.length = i.cards.length ∧
                     ∀ card ∈ i.cards, card ∈ o.valid ∨ card ∈ o.fraud ∧
                     (card ∈ o.valid ↔ ¬ isFraud card) ∧
                     (card ∈ o.fraud ↔ isFraud card)

example : Spec.pre { cards := [{ number := "1234567890123456", cvv := "123", expiry := "1223" },
                               { number := "6543210987654321", cvv := "456", expiry := "3425" }] } ∧
          Spec.post { cards := [{ number := "1234567890123456", cvv := "123", expiry := "1223" },
                                 { number := "6543210987654321", cvv := "456", expiry := "3425" }] }
                    { valid := [{ number := "1234567890123456", cvv := "123", expiry := "1223" }],
                                 fraud := [{ number := "6543210987654321", cvv := "456", expiry := "3425" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { valid := x.cards.filter (fun card => ¬ isFraud card),
    fraud := x.cards.filter (fun card => isFraud card) }
