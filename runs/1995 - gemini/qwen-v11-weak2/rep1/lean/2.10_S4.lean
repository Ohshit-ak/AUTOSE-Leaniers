import ContractForge
open ContractForge

-- 2.10/S4: Critical resources (those that can support only a restricted number of simultaneous uses) are assigned solely through this allocation system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  criticalResource : String
  usingCount      : Nat
  maxUses         : Nat
  deriving DecidableEq, Repr

structure Output where
  criticalResource : String
  usingCount      : Nat
  maxUses         : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.maxUses
  post := fun i o => o.criticalResource = i.criticalResource ∧
                     o.usingCount = i.usingCount + 1 ∧
                     o.maxUses = i.maxUses ∧
                     (o.usingCount ≤ i.maxUses → o.criticalResource = i.criticalResource)

example : Spec.pre { criticalResource := "database", usingCount := 2, maxUses := 5 } ∧
          Spec.post { criticalResource := "database", usingCount := 2, maxUses := 5 }
                    { criticalResource := "database", usingCount := 3, maxUses := 5 } := by
  unfold Spec; decide
