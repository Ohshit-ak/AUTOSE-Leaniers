import ContractForge
open ContractForge

-- 3.4.3/S2: If the order is incorrect, the customer will be able to revise and update their order.
-- compiles: False · rejects_bad_example: None · checked: False

structure Order where
  items   : List String
  quantity: List Nat
  deriving DecidableEq, Repr

structure Input where
  order   : Order
  deriving DecidableEq, Repr

structure Output where
  order   : Order
  revised : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.order.quantity.length = i.order.items.length
  post := fun i o => o.revised = true ↔
    ∃ j, 0 ≤ j ∧ j < i.order.quantity.length ∧
    (i.order.quantity[j] ≠ o.order.quantity[j] ∨
     i.order.items[j] ≠ o.order.items[j])

example : Spec.pre { order := { items := ["item1", "item2"], quantity := [5, 10] } } ∧
          Spec.post { order := { items := ["item1", "item2"], quantity := [5, 10] },
                      revised := true }
                    { order := { items := ["item1", "item2"], quantity := [5, 11] },
                      revised := true } := by
  unfold Spec; decide
