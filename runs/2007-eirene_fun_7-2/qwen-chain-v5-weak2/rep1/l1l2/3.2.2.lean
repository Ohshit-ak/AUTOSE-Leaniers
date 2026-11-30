import ContractForge
open ContractForge

-- 3.2.2: 3.2.2 The level of coverage should be at least 95% of the time over 95% of the designated coverage area for a radio installed in a vehicle with an external antenna. (O)

-- L0 spec

structure Input where
  coverageArea : Nat
  actualCoverage : Nat
  deriving DecidableEq, Repr

structure Output where
  levelOfCoverage : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.coverageArea
  post := fun i o => o.levelOfCoverage = true ↔
    (i.actualCoverage * 100 / i.coverageArea ≥ 95) ∧
    (i.actualCoverage * 100 / i.coverageArea < 100)

example : Spec.pre { coverageArea := 1000, actualCoverage := 950 } ∧
          Spec.post { coverageArea := 1000, actualCoverage := 950 }
                    { levelOfCoverage := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { levelOfCoverage := decide ((x.actualCoverage * 100 / x.coverageArea ≥ 95) ∧
    (x.actualCoverage * 100 / x.coverageArea < 100)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
