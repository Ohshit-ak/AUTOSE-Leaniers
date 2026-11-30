import ContractForge
open ContractForge

-- 5.5/R2: For returning customers, the system shall validate 'existing' credit card in system after each log in.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { customer := x.customer,
    validated := decide (∃ cc ∈ x.customer.creditCards, cc.cardNumber ≠ "" ∧
    (10 ≤ cc.cardNumber.length ∧ cc.cardNumber.length ≤ 19 ∧
     1 ≤ cc.expMonth ∧ cc.expMonth ≤ 12 ∧
     2000 ≤ cc.expYear ∧
     100 ≤ cc.cvv)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
