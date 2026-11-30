import ContractForge
open ContractForge

-- Design Constraints/I2: The will be a provision to create a minimum quantity of vouchers at one time (such minimum numbers will be decided by the management team).
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  quantity : Nat
  min_qty  : Nat
  deriving DecidableEq, Repr

structure Output where
  success  : Bool
  actual_qty : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.quantity ≥ i.min_qty
  post := fun i o => (o.success = true ↔ i.quantity = o.actual_qty) ∧
                     (o.success = false → o.actual_qty = 0)

example : Spec.pre { quantity := 100, min_qty := 50 } ∧
          Spec.post { quantity := 100, min_qty := 50 }
                    { success := true, actual_qty := 100 } := by
  unfold Spec; decide
