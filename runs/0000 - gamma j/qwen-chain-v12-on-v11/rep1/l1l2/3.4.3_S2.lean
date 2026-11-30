import ContractForge
open ContractForge

-- 3.4.3/S2: If the order is incorrect, the customer will be able to revise and update their order.

-- L0 spec

structure Order where
  items    : List String
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  currentOrder : Order
  revisedOrder : Option Order
  deriving DecidableEq, Repr

structure Output where
  currentOrder : Order
  revisedOrder : Option Order
  confirmed    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.revisedOrder.isSome
  post := fun i o => (o.confirmed = true ↔
    (o.currentOrder = i.currentOrder ∧ o.revisedOrder = i.revisedOrder) ∨
    (o.currentOrder = i.revisedOrder.getD i.currentOrder ∧ o.revisedOrder = none)) ∧
    (o.revisedOrder = i.revisedOrder → o.confirmed = false)

example : Spec.pre { currentOrder := { items := ["item1"], quantity := 3 }, revisedOrder := some { items := ["item2"], quantity := 5 } } ∧
          Spec.post { currentOrder := { items := ["item1"], quantity := 3 }, revisedOrder := some { items := ["item2"], quantity := 5 } }
                    { currentOrder := { items := ["item2"], quantity := 5 }, revisedOrder := some { items := ["item2"], quantity := 5 }, confirmed := false } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  currentOrder : Order
  revisedOrder : Option Order
  deriving DecidableEq, Repr

def ComputeIntermediateContract : Contract Input Mid where
  pre  := fun i => i.revisedOrder.isSome
  post := fun i m => (m.currentOrder = i.currentOrder ∧ m.revisedOrder = i.revisedOrder) ∨
                     (m.currentOrder = i.revisedOrder.getD i.currentOrder ∧ m.revisedOrder = none)

def FinalizeContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.confirmed = true ↔
    (o.currentOrder = m.currentOrder ∧ o.revisedOrder = m.revisedOrder) ∨
    (o.currentOrder = m.revisedOrder.getD m.currentOrder ∧ o.revisedOrder = none)) ∧
    (o.revisedOrder = m.revisedOrder → o.confirmed = false)
