import ContractForge
open ContractForge

-- 3.4.3/S2: If the order is incorrect, the customer will be able to revise and update their order.
-- compiles: True · rejects_bad_example: True · checked: True

structure Order where
  items    : List String
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  currentOrder : Order
  revisedItems : List String
  revisedQuantity : Nat
  deriving DecidableEq, Repr

structure Output where
  updatedOrder : Option Order
  success     : Bool
  message     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentOrder.quantity ≠ 0
  post := fun i o => (o.success = true ↔
    (o.updatedOrder.isSome ∧
     o.updatedOrder.getD { items := i.revisedItems, quantity := i.revisedQuantity } = { items := i.revisedItems, quantity := i.revisedQuantity })) ∧
    (o.success = false → o.message = "Order could not be updated.")

example : Spec.pre { currentOrder := { items := ["item1", "item2"], quantity := 5 },
                     revisedItems := ["item2", "item3"],
                     revisedQuantity := 7 } ∧
          Spec.post { currentOrder := { items := ["item1", "item2"], quantity := 5 },
                      revisedItems := ["item2", "item3"],
                      revisedQuantity := 7 }
                    { updatedOrder := some { items := ["item2", "item3"], quantity := 7 },
                      success := true, message := "" } := by
  unfold Spec; decide
