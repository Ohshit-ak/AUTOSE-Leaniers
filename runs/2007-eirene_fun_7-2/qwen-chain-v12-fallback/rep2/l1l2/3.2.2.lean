import ContractForge
open ContractForge

-- 3.2.2: 3.2.2 The level of coverage should be at least 95% of the time over 95% of the designated coverage area for a radio installed in a vehicle with an external antenna. (O)

-- L0 spec

structure Input where
  coverageArea : Nat
  designatedArea : Nat
  time : Nat
  deriving DecidableEq, Repr

structure Output where
  levelOfCoverage : Nat
  timePeriod : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.coverageArea > 0 ∧ i.designatedArea > 0 ∧ i.time > 0
  post := fun i o => o.levelOfCoverage ≥ 95 ∧
                      o.timePeriod = i.time ∧
                      (o.levelOfCoverage = 95 ↔
                       (i.coverageArea * 95 / 100) ≤ i.designatedArea) ∧
                      (o.levelOfCoverage = 96 ↔
                       (i.coverageArea * 96 / 100) ≤ i.designatedArea) ∧
                      (o.levelOfCoverage = 97 ↔
                       (i.coverageArea * 97 / 100) ≤ i.designatedArea) ∧
                      (o.levelOfCoverage = 98 ↔
                       (i.coverageArea * 98 / 100) ≤ i.designatedArea) ∧
                      (o.levelOfCoverage = 99 ↔
                       (i.coverageArea * 99 / 100) ≤ i.designatedArea) ∧
                      (o.levelOfCoverage = 100 ↔
                       (i.coverageArea * 100 / 100) ≤ i.designatedArea)

example : Spec.pre { coverageArea := 1000, designatedArea := 950, time := 10000 } ∧
          Spec.post { coverageArea := 1000, designatedArea := 950, time := 10000 }
                    { levelOfCoverage := 95, timePeriod := 10000 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { levelOfCoverage := if (x.coverageArea * 95 / 100) ≤ x.designatedArea then 95 else
                        if (x.coverageArea * 96 / 100) ≤ x.designatedArea then 96 else
                        if (x.coverageArea * 97 / 100) ≤ x.designatedArea then 97 else
                        if (x.coverageArea * 98 / 100) ≤ x.designatedArea then 98 else
                        if (x.coverageArea * 99 / 100) ≤ x.designatedArea then 99 else
                        if (x.coverageArea * 100 / 100) ≤ x.designatedArea then 100 else 94,
    timePeriod := x.time }
