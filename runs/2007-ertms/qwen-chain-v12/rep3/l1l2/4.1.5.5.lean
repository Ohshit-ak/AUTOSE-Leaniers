import ContractForge
open ContractForge

-- 4.1.5.5: The trainborne equipment shall remain in Full Supervision until the trainborne equipment is not active any longer, when Shunting is selected or when Partial Supervision information is received.

-- L0 spec

structure Input where
  active : Bool
  shuntingSelected : Bool
  partialSupervisionInfoReceived : Bool
  deriving DecidableEq, Repr

structure Output where
  inFullSupervision : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.active
  post := fun i o => o.inFullSupervision ↔
    (¬i.shuntingSelected ∧ ¬i.partialSupervisionInfoReceived) ∨
    (i.shuntingSelected ∨ i.partialSupervisionInfoReceived)

example : Spec.pre { active := true, shuntingSelected := false, partialSupervisionInfoReceived := false } ∧ Spec.post { active := true, shuntingSelected := false, partialSupervisionInfoReceived := false } { inFullSupervision := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { inFullSupervision := decide ((¬x.shuntingSelected ∧ ¬x.partialSupervisionInfoReceived) ∨
    (x.shuntingSelected ∨ x.partialSupervisionInfoReceived)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
