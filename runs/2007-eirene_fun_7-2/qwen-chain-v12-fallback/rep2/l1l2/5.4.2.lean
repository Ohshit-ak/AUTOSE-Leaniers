import ContractForge
open ContractForge

-- 5.4.2: 5.4.2 Radio equipment installed in a drivers Cab shall not obstruct the drivers vision or otherwise hinder the safe driving of the train. (M)

-- L0 spec

structure Input where
  cabVision : Nat
  radioObstruction : Nat
  deriving DecidableEq, Repr

structure Output where
  safeToDrive : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabVision ≥ 5 ∧ i.radioObstruction ≤ 5
  post := fun i o => o.safeToDrive = true ↔
    (i.cabVision - i.radioObstruction ≥ 5)

example : Spec.pre { cabVision := 10, radioObstruction := 3 } ∧
          Spec.post { cabVision := 10, radioObstruction := 3 }
                    { safeToDrive := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { safeToDrive := decide ((x.cabVision - x.radioObstruction ≥ 5)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
