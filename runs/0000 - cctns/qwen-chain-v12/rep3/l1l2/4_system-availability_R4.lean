import ContractForge
open ContractForge

-- 4/system-availability/R4: The number of incidents of unplanned downtime for the System must not exceed <x> per <rolling three month period>.

-- L0 spec

structure Input where
  incidents : Nat
  deriving DecidableEq, Repr

structure Output where
  incidents : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.incidents ≤ 3
  post := fun i o => o.incidents = i.incidents ∧ i.incidents ≤ 3

example : Spec.pre { incidents := 2 } ∧ Spec.post { incidents := 2 } { incidents := 2 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { incidents := x.incidents }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
