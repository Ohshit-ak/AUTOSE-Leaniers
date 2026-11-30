import ContractForge
open ContractForge

-- 2.10/S4: Critical resources (those that can support only a restricted number of simultaneous uses) are assigned solely through this allocation system.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { resourceID := x.resourceID,
    usageCount := x.usageCount - 1 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
