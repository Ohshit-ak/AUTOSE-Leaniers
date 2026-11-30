import ContractForge
open ContractForge

-- 3.4.3/S3: The customer will then receive a confirmation email with the specific order details.

-- L0 spec

structure Order where
  id         : Nat
  items      : List String
  totalPrice : Nat
  deliveryAddress : String
  deriving DecidableEq, Repr

structure Input where
  customerEmail : String
  order : Order
  deriving DecidableEq, Repr

structure Output where
  sentTo : String
  order  : Order
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customerEmail ≠ ""
  post := fun i o => (o.sentTo = i.customerEmail ↔
    o.order.id = i.order.id ∧
    o.order.items = i.order.items ∧
    o.order.totalPrice = i.order.totalPrice ∧
    o.order.deliveryAddress = i.order.deliveryAddress)

example : Spec.pre { customerEmail := "customer@example.com", order := { id := 123, items := ["Item A", "Item B"], totalPrice := 50, deliveryAddress := "123 Main St" } } ∧
          Spec.post { customerEmail := "customer@example.com", order := { id := 123, items := ["Item A", "Item B"], totalPrice := 50, deliveryAddress := "123 Main St" } }
                    { sentTo := "customer@example.com", order := { id := 123, items := ["Item A", "Item B"], totalPrice := 50, deliveryAddress := "123 Main St" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentTo := x.customerEmail, order := x.order }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
