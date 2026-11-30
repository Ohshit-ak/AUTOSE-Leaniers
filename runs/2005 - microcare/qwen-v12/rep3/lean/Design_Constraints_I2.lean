import ContractForge
open ContractForge

-- Design Constraints/I2: The will be a provision to create a minimum quantity of vouchers at one time (such minimum numbers will be decided by the management team).
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  minQuantity : Nat
  quantity    : Nat
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Output where
  created    : Nat
  failedAttempts : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.minQuantity ∧ i.quantity ≥ i.minQuantity
  post := fun i o => o.created = i.quantity ∧
                     o.failedAttempts = i.failedAttempts + (if i.quantity < i.minQuantity then 1 else 0)

example : Spec.pre { minQuantity := 10, quantity := 20, failedAttempts := 5 } ∧
          Spec.post { minQuantity := 10, quantity := 20, failedAttempts := 5 }
                    { created := 20, failedAttempts := 5 } := by
  unfold Spec; decide
