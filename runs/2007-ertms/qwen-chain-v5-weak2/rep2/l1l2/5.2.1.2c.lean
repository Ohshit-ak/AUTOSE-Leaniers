import ContractForge
open ContractForge

-- 5.2.1.2c: In ETCS with RBC this restriction on performance shall, if possible be transmitted to the RBC.

-- L0 spec

structure Input where
  equipmentFailure : Bool
  performanceRestriction : String
  deriving DecidableEq, Repr

structure Output where
  transmittedToRBC : Bool
  performanceRestriction : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.equipmentFailure = true
  post := fun i o => (o.transmittedToRBC = true ↔
    i.performanceRestriction ≠ "" ∧
    (i.equipmentFailure = true → o.transmittedToRBC = true)) ∧
    (o.performanceRestriction = i.performanceRestriction ↔
    (i.equipmentFailure = true ∧ i.performanceRestriction ≠ ""))

example : Spec.pre { equipmentFailure := true, performanceRestriction := "speed limit" } ∧
          Spec.post { equipmentFailure := true, performanceRestriction := "speed limit" }
                    { transmittedToRBC := true, performanceRestriction := "speed limit" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { transmittedToRBC := x.performanceRestriction ≠ "" ∧ (x.equipmentFailure = true → x.transmittedToRBC = true),
    performanceRestriction := if (x.equipmentFailure = true ∧ x.performanceRestriction ≠ "") then x.performanceRestriction else x.performanceRestriction }
