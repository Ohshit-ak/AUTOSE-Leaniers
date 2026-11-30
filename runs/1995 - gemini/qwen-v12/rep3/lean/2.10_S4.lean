import ContractForge
open ContractForge

-- 2.10/S4: Critical resources (those that can support only a restricted number of simultaneous uses) are assigned solely through this allocation system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  criticalResources : List Nat
  deriving DecidableEq, Repr

structure Output where
  assignedResources : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criticalResources.Nodup
  post := fun i o => o.assignedResources.length ≤ i.criticalResources.length ∧
                     (∀ r ∈ o.assignedResources, ∃ c ∈ i.criticalResources, r = c) ∧
                     (o.assignedResources.length = i.criticalResources.length →
                      o.assignedResources.Nodup) ∧
                     (o.assignedResources ≠ [])

example : Spec.pre { criticalResources := [1, 2, 3] } ∧ Spec.post { criticalResources := [1, 2, 3] } { assignedResources := [1, 2, 3] } := by
  unfold Spec; decide
