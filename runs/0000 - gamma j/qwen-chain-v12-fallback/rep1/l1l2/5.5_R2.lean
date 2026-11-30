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

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { validated := decide (∃ cc ∈ x.customer.cards, cc.expiry.toList.all Char.isDigit = true ∧
    (cc.expiry.length = 4 →
      ∃ c ∈ x.customer.cards, c.number = cc.number &&
                              c.cvv = cc.cvv &&
                              c.expiry = cc.expiry)),
    message := if decide (∃ cc ∈ x.customer.cards, cc.expiry.toList.all Char.isDigit = true ∧
      (cc.expiry.length = 4 →
        ∃ c ∈ x.customer.cards, c.number = cc.number &&
                                c.cvv = cc.cvv &&
                                c.expiry = cc.expiry)) = true then "" else "No valid credit card found." }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
