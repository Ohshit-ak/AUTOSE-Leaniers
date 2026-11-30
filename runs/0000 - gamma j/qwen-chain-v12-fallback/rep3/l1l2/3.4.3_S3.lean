import ContractForge
open ContractForge

-- 3.4.3/S3: The customer will then receive a confirmation email with the specific order details.

-- L0 spec

structure Order where
  items   : List String
  total   : Nat
  deriving DecidableEq, Repr

structure Input where
  customerEmail : String
  order         : Order
  deriving DecidableEq, Repr

structure Output where
  sentEmail : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customerEmail ≠ ""
  post := fun i o => (o.sentEmail = true ↔
    i.order.items.Nodup ∧
    i.order.total > 0 ∧
    i.customerEmail.toList.all Char.isAlphanum = true)

example : Spec.pre { customerEmail := "john.doe@example.com", order := { items := ["item1", "item2"], total := 150 } } ∧ Spec.post { customerEmail := "john.doe@example.com", order := { items := ["item1", "item2"], total := 150 } } { sentEmail := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentEmail := decide (x.order.items.Nodup ∧
    x.order.total > 0 ∧
    x.customerEmail.toList.all Char.isAlphanum = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
