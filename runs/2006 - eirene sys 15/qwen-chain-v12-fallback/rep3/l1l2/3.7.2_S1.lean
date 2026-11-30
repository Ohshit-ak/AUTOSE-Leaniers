import ContractForge
open ContractForge

-- 3.7.2/S1: The network shall terminate the ongoing VGCS/VBS call if it receives the 3-digit sequence "***" transmitted via DTMF signals.

-- L0 spec

structure Input where
  sequence : String
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  deriving DecidableEq, Repr

-- IMPL: The network terminates the ongoing VGCS/VBS call if it receives the 3-digit sequence "***" via DTMF signals.

def Spec : Contract Input Output where
  pre  := fun i => i.sequence.length = 3 ∧ i.sequence.toList.all Char.isDigit = true
  post := fun i o => (o.terminated = true ↔ i.sequence = "3**")

example : Spec.pre { sequence := "111" } ∧ Spec.post { sequence := "111" } { terminated := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { terminated := decide (x.sequence = "3**") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
