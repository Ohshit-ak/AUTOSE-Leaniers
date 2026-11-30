import ContractForge
open ContractForge

-- 3.4.3/S3: The customer will then receive a confirmation email with the specific order details.
-- compiles: False · rejects_bad_example: None · checked: False

structure Order where
  id      : Nat
  items   : List String
  total   : Nat
  deriving DecidableEq, Repr

structure Input where
  email   : String
  order   : Order
  deriving DecidableEq, Repr

structure Output where
  sent    : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.email ≠ ""
  post := fun i o => (o.sent = true ↔ i.order.items.Nodup ∧ i.order.total ≥ 0) ∧
                     (o.sent = true → o.message = "Your order has been confirmed. " ++ i.order.items.map String.quote ++ " Total: " ++ i.order.total.toString)

example : Spec.pre { email := "customer@example.com", order := { id := 1, items := ["Item A", "Item B"], total := 50 } } ∧
          Spec.post { email := "customer@example.com", order := { id := 1, items := ["Item A", "Item B"], total := 50 } }
                    { sent := true, message := "Your order has been confirmed. \"Item A\", \"Item B\" Total: 50" } := by
  unfold Spec; decide
