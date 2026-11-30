import ContractForge
open ContractForge

-- 2.10/S4: Critical resources (those that can support only a restricted number of simultaneous uses) are assigned solely through this allocation system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  criticalResources : List Nat
  currentUsage     : List Nat
  deriving DecidableEq, Repr

structure Output where
  assignedResources : List Nat
  currentUsage     : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criticalResources.Nodup
  post := fun i o => o.currentUsage = i.currentUsage ∧
                     (o.assignedResources.length ≤ i.criticalResources.length) ∧
                     (∀ r ∈ o.assignedResources, ∃ c ∈ i.criticalResources, c = r) ∧
                     (∀ r ∈ i.criticalResources, ∃ a ∈ o.assignedResources, a = r)

example : Spec.pre { criticalResources := [10, 20, 30], currentUsage := [5, 15, 25] } ∧
          Spec.post { criticalResources := [10, 20, 30], currentUsage := [5, 15, 25] }
                    { assignedResources := [10, 20, 30], currentUsage := [5, 15, 25] } := by
  unfold Spec; decide
