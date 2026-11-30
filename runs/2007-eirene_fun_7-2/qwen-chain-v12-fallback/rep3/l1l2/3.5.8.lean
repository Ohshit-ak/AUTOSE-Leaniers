import ContractForge
open ContractForge

-- 3.5.8: 3.5.8 Requirement 3.5.7 needs further technical specification changes before field implementation can be achieved. (I)

-- L0 spec

structure Area where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  areas : List Area
  targetAreas : List Area
  deriving DecidableEq, Repr

structure Output where
  canHandle : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.areas.Nodup
  post := fun i o => o.canHandle ↔
    (i.targetAreas.length = 0 → true) ∧
    (i.targetAreas.length > 0 →
      i.targetAreas.all (fun a => a ∈ i.areas) ∧
      i.targetAreas.Nodup)

example : Spec.pre { areas := [{ id := 1 }, { id := 2 }], targetAreas := [] } ∧
          Spec.post { areas := [{ id := 1 }, { id := 2 }], targetAreas := [] }
                    { canHandle := true } := by
  unfold Spec; decide

example : Spec.pre { areas := [{ id := 1 }, { id := 2 }], targetAreas := [{ id := 1 }, { id := 3 }] } ∧
          Spec.post { areas := [{ id := 1 }, { id := 2 }], targetAreas := [{ id := 1 }, { id := 3 }] }
                    { canHandle := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { canHandle := decide ((x.targetAreas.length = 0 → true) ∧
    (x.targetAreas.length > 0 →
      x.targetAreas.all (fun a => a ∈ x.areas) ∧
      x.targetAreas.Nodup)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
