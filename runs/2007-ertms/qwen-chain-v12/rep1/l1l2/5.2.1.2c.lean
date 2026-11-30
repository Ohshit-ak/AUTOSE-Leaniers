import ContractForge
open ContractForge

-- 5.2.1.2c: In ETCS with RBC this restriction on performance shall, if possible be transmitted to the RBC.

-- L0 spec

structure Input where
  equipmentFailure : Bool
  restriction      : String
  deriving DecidableEq, Repr

structure Output where
  transmittedToRBC : Bool
  restriction      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.equipmentFailure = true
  post := fun i o => (o.transmittedToRBC = true ↔
    (i.restriction ≠ "" ∧ i.equipmentFailure = true)) ∧
    o.restriction = i.restriction

example : Spec.pre { equipmentFailure := true, restriction := "speed limit" } ∧
          Spec.post { equipmentFailure := true, restriction := "speed limit" }
                    { transmittedToRBC := true, restriction := "speed limit" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transmittedToRBC := decide ((x.restriction ≠ "" ∧ x.equipmentFailure = true)),
    restriction := x.restriction }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
