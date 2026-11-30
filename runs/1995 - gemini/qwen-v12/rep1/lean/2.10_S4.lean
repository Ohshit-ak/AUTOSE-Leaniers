import ContractForge
open ContractForge

-- 2.10/S4: Critical resources (those that can support only a restricted number of simultaneous uses) are assigned solely through this allocation system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  resourceID : Nat
  usageCount : Nat
  deriving DecidableEq, Repr

structure Output where
  resourceID : Nat
  usageCount : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.usageCount
  post := fun i o => o.resourceID = i.resourceID ∧
                     o.usageCount = i.usageCount - 1

example : Spec.pre { resourceID := 1, usageCount := 5 } ∧
          Spec.post { resourceID := 1, usageCount := 5 }
                    { resourceID := 1, usageCount := 4 } := by
  unfold Spec; decide
