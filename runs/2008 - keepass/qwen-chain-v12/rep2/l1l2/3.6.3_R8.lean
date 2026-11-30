import ContractForge
open ContractForge

-- 3.6.3/R8: A subgroup cannot be created when no group is selected

-- L0 spec

structure Input where
  selectedGroup : Option Nat
  deriving DecidableEq, Repr

structure Output where
  subgroupCreated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedGroup ≠ none
  post := fun i o => o.subgroupCreated = false ↔ i.selectedGroup = none

example : Spec.pre { selectedGroup := some 1 } ∧ Spec.post { selectedGroup := some 1 } { subgroupCreated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { subgroupCreated := decide (¬ (x.selectedGroup = none)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
