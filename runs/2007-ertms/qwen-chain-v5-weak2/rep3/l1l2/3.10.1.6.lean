import ContractForge
open ContractForge

-- 3.10.1.6: Once received onboard the national values shall remain valid even if the onboard equipment is switched off

-- L0 spec

structure Input where
  nationalValues : String
  onboardEquipment : Bool
  deriving DecidableEq, Repr

structure Output where
  nationalValues : String
  onboardEquipment : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.onboardEquipment = true
  post := fun i o => o.nationalValues = i.nationalValues ∧
                     o.onboardEquipment = i.onboardEquipment

example : Spec.pre { nationalValues := "values", onboardEquipment := true } ∧ Spec.post { nationalValues := "values", onboardEquipment := true } { nationalValues := "values", onboardEquipment := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { nationalValues := x.nationalValues,
    onboardEquipment := x.onboardEquipment }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
