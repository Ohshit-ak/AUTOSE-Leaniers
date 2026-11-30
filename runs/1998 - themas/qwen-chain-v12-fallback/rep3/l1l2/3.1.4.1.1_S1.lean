import ContractForge
open ContractForge

-- 3.1.4.1.1/S1: The THEMAS system shall determine wh en a reported temperature or a changed temperature setting exceeds the limits set by the overtemperature values.

-- L0 spec

structure Input where
  reportedTemp : Nat
  overtempValues : List Nat
  deriving DecidableEq, Repr

structure Output where
  exceeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.reportedTemp ≠ 0 ∧ i.overtempValues.Nodup
  post := fun i o => o.exceeded = true ↔ ∃ v ∈ i.overtempValues, i.reportedTemp ≥ v

example : Spec.pre { reportedTemp := 85, overtempValues := [80, 90] } ∧
          Spec.post { reportedTemp := 85, overtempValues := [80, 90] }
                    { exceeded := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { exceeded := decide (∃ v ∈ x.overtempValues, x.reportedTemp ≥ v) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
