import ContractForge
open ContractForge

-- 3.4.3/S3: The customer will then receive a confirmation email with the specific order details.
-- compiles: True · rejects_bad_example: True · checked: True

structure Order where
  id       : Nat
  customer : String
  items    : List String
  total    : Nat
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
    i.customerEmail.toList.all Char.isLower = true) ∧
    (o.sentEmail = false ↔
    i.order.items = [] ∨ i.order.total = 0)

example : Spec.pre { customerEmail := "a", order := { id := 1, customer := "Bob", items := ["item1"], total := 10 } } ∧ Spec.post { customerEmail := "a", order := { id := 1, customer := "Bob", items := ["item1"], total := 10 } } { sentEmail := true } := by
  unfold Spec; decide
