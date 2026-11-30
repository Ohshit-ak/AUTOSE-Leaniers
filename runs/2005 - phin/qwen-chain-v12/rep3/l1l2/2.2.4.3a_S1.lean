import ContractForge
open ContractForge

-- 2.2.4.3a/S1: Exposure investigation data to be captured must include information related to exposure levels, type of exposure (e.g., intimate, social, household, common conveyance), place of exposure, length of time the entity was exposed, frequency of exposure, and the entity's proximity to the source of exposure.

-- L0 spec

structure Exposure where
  level        : String
  type         : String
  place        : String
  timeExposed  : Nat
  frequency    : Nat
  proximity    : String
  deriving DecidableEq, Repr

structure Input where
  exposures : List Exposure
  deriving DecidableEq, Repr

structure Output where
  validExposures : List Exposure
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.exposures.Nodup
  post := fun i o =>
    o.validExposures.length = i.exposures.length ∧
    ∀ e ∈ i.exposures, o.validExposures.contains e ∧
    (e.level ≠ "" ∧ e.type ≠ "" ∧ e.place ≠ "" ∧ 0 < e.timeExposed ∧ 0 < e.frequency ∧ e.proximity ≠ "")

example : Spec.pre { exposures := [{ level := "high", type := "intimate", place := "home", timeExposed := 1, frequency := 1, proximity := "close" },
                                    { level := "medium", type := "social", place := "work", timeExposed := 2, frequency := 2, proximity := "moderate" }] } ∧
          Spec.post { exposures := [{ level := "high", type := "intimate", place := "home", timeExposed := 1, frequency := 1, proximity := "close" },
                                     { level := "medium", type := "social", place := "work", timeExposed := 2, frequency := 2, proximity := "moderate" }] }
                    { validExposures := [{ level := "high", type := "intimate", place := "home", timeExposed := 1, frequency := 1, proximity := "close" },
                                         { level := "medium", type := "social", place := "work", timeExposed := 2, frequency := 2, proximity := "moderate" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { validExposures := x.exposures.filter (fun e => e.level ≠ "" ∧ e.type ≠ "" ∧ e.place ≠ "" ∧ 0 < e.timeExposed ∧ 0 < e.frequency ∧ e.proximity ≠ "")
  }
