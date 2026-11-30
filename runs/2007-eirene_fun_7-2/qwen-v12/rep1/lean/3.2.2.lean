import ContractForge
open ContractForge

-- 3.2.2: 3.2.2 The level of coverage should be at least 95% of the time over 95% of the designated coverage area for a radio installed in a vehicle with an external antenna. (O)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  coverageArea : Nat
  actualCoverage : Nat
  deriving DecidableEq, Repr

structure Output where
  coverageLevel : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.coverageArea > 0 ∧ i.actualCoverage ≥ 950 * i.coverageArea / 1000
  post := fun i o => o.coverageLevel = 95

example : Spec.pre { coverageArea := 1000, actualCoverage := 950 } ∧
          Spec.post { coverageArea := 1000, actualCoverage := 950 }
                    { coverageLevel := 95 } := by
  unfold Spec; decide
