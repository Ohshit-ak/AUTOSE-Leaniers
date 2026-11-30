import ContractForge
open ContractForge

-- 3.14/S5: The TCS system shall provide, for the operator and maintainer, an embedded or add-on interactive training courseware with self-paced instruction, duplicating UAV flight performance characteristics, capabilities, and limitations. [SSS492] The OUTRIDER TCS system shall be compatible with the U.S.

-- L0 spec

structure Input where
  operator : Bool
  maintainer : Bool
  deriving DecidableEq, Repr

structure Output where
  courseware : String
  self_paced : Bool
  capabilities : String
  limitations : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operator ∨ i.maintainer
  post := fun i o =>
    o.self_paced = true ∧
    o.capabilities = "UAV flight performance characteristics" ∧
    o.limitations = "UAV flight performance limitations" ∧
    o.courseware ≠ ""

example : Spec.pre { operator := true, maintainer := false } ∧
          Spec.post { operator := true, maintainer := false }
                    { courseware := "Interactive Training Module", self_paced := true, capabilities := "UAV flight performance characteristics", limitations := "UAV flight performance limitations" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { courseware := "Interactive Training Module",
    self_paced := true,
    capabilities := "UAV flight performance characteristics",
    limitations := "UAV flight performance limitations" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
