import ContractForge
open ContractForge

-- 2.10/S4: Critical resources (those that can support only a restricted number of simultaneous uses) are assigned solely through this allocation system.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { assignedResources := (x.criticalResources.filter (fun r => decide (∃ c ∈ x.criticalResources, r = c))).take x.criticalResources.length }
