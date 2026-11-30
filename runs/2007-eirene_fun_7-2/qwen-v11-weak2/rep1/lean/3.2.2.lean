import ContractForge
open ContractForge

-- 3.2.2: 3.2.2 The level of coverage should be at least 95% of the time over 95% of the designated coverage area for a radio installed in a vehicle with an external antenna. (O)
-- compiles: True · rejects_bad_example: True · checked: True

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
