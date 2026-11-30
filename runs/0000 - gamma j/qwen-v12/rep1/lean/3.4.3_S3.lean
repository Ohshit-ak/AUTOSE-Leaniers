import ContractForge
open ContractForge

-- 3.4.3/S3: The customer will then receive a confirmation email with the specific order details.
-- compiles: True · rejects_bad_example: True · checked: True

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
