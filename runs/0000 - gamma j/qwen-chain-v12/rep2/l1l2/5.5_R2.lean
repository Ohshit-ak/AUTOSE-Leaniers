import ContractForge
open ContractForge

-- 5.5/R2: For returning customers, the system shall validate 'existing' credit card in system after each log in.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { valid := decide (∃ c ∈ x.cards, c.number = x.number ∧ c.expDate = x.expDate ∧ c.cvv = x.cvv) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
