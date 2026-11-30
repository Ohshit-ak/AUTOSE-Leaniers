import ContractForge
open ContractForge

-- 2.10/S4: Critical resources (those that can support only a restricted number of simultaneous uses) are assigned solely through this allocation system.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { assignedResources := x.criticalResources.filter (fun r => ∃ c ∈ x.criticalResources, c = r),
    currentUsage := x.currentUsage }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
