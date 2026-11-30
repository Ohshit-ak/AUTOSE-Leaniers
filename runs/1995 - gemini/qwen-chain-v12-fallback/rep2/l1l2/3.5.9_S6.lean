import ContractForge
open ContractForge

-- 3.5.9/S6: The software must be strictly modular, i.e. the functionality of a subsystem should correspond to that which belongs to that subsystem and only to that, so that software for different subsystems can be installed and maintained independently of all the rest.This is needed in particular for multi-instrument operation, for example, as instruments share the same subsystems on the telescope.

-- L0 spec

structure Input where
  subsystemA : Nat
  subsystemB : Nat
  subsystemC : Nat
  deriving DecidableEq, Repr

structure Output where
  resultA    : Nat
  resultB    : Nat
  resultC    : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystemA + i.subsystemB + i.subsystemC = 10
  post := fun i o => o.resultA = i.subsystemA ∧
                     o.resultB = i.subsystemB ∧
                     o.resultC = i.subsystemC

example : Spec.pre { subsystemA := 3, subsystemB := 4, subsystemC := 3 } ∧
          Spec.post { subsystemA := 3, subsystemB := 4, subsystemC := 3 }
                    { resultA := 3, resultB := 4, resultC := 3 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { resultA := x.subsystemA,
    resultB := x.subsystemB,
    resultC := x.subsystemC }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
