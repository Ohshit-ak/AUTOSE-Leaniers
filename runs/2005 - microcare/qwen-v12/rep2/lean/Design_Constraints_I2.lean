import ContractForge
open ContractForge

-- Design Constraints/I2: The will be a provision to create a minimum quantity of vouchers at one time (such minimum numbers will be decided by the management team).
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  quantity : Nat
  minimumQuantity : Nat
  deriving DecidableEq, Repr

structure Output where
  created : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.quantity ≥ i.minimumQuantity
  post := fun i o => o.created = i.quantity

example : Spec.pre { quantity := 100, minimumQuantity := 50 } ∧
          Spec.post { quantity := 100, minimumQuantity := 50 }
                    { created := 100 } := by
  unfold Spec; decide
