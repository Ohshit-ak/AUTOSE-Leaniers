import ContractForge
open ContractForge

-- 2.2.4.3a/S1: Exposure investigation data to be captured must include information related to exposure levels, type of exposure (e.g., intimate, social, household, common conveyance), place of exposure, length of time the entity was exposed, frequency of exposure, and the entity's proximity to the source of exposure.

-- L0 spec

structure Exposure where
  level     : String
  type      : String
  place     : String
  time      : Nat
  frequency : Nat
  proximity : Nat
  deriving DecidableEq, Repr

structure Input where
  exposure : Exposure
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.exposure.level ≠ "" ∧
                   i.exposure.type ≠ "" ∧
                   i.exposure.place ≠ "" ∧
                   0 < i.exposure.time ∧
                   0 < i.exposure.frequency ∧
                   0 < i.exposure.proximity
  post := fun i o => (o.valid = true ↔
    i.exposure.level = "high" ∨
    i.exposure.level = "medium" ∨
    (i.exposure.level = "low" ∧
     i.exposure.time < 5 ∧
     i.exposure.proximity < 3))

example : Spec.pre { exposure := { level := "high", type := "intimate", place := "home", time := 1, frequency := 1, proximity := 1 } } ∧
          Spec.post { exposure := { level := "high", type := "intimate", place := "home", time := 1, frequency := 1, proximity := 1 } }
                    { valid := true } := by
  unfold Spec; decide

example : Spec.pre { exposure := { level := "low", type := "intimate", place := "home", time := 10, frequency := 1, proximity := 5 } } ∧
          Spec.post { exposure := { level := "low", type := "intimate", place := "home", time := 10, frequency := 1, proximity := 5 } }
                    { valid := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { valid := decide (x.exposure.level = "high" ∨
    x.exposure.level = "medium" ∨
    (x.exposure.level = "low" ∧
     x.exposure.time < 5 ∧
     x.exposure.proximity < 3)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
