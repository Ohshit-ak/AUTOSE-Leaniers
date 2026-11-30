import ContractForge
open ContractForge

-- 3.4.3/S2: If the order is incorrect, the customer will be able to revise and update their order.
-- compiles: True · rejects_bad_example: True · checked: True

structure Order where
  items   : List String
  quantity: List Nat
  deriving DecidableEq, Repr

structure Input where
  currentOrder : Order
  revisedItems : List String
  revisedQuantity : List Nat
  deriving DecidableEq, Repr

structure Output where
  updatedOrder : Order
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentOrder.items.length = i.revisedItems.length ∧
                  i.currentOrder.quantity.length = i.revisedQuantity.length
  post := fun i o => o.updatedOrder.items = i.revisedItems ∧
                     o.updatedOrder.quantity = i.revisedQuantity ∧
                     o.updatedOrder.items.length = o.updatedOrder.quantity.length

example : Spec.pre { currentOrder := { items := ["item1", "item2"], quantity := [2, 3] },
                     revisedItems := ["item1", "item2"], revisedQuantity := [2, 3] } ∧
          Spec.post { currentOrder := { items := ["item1", "item2"], quantity := [2, 3] },
                      revisedItems := ["item1", "item2"], revisedQuantity := [2, 3] }
                    { updatedOrder := { items := ["item1", "item2"], quantity := [2, 3] } } := by
  unfold Spec; decide
