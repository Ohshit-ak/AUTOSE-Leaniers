import ContractForge
open ContractForge

-- 3.2.2: 3.2.2 The level of coverage should be at least 95% of the time over 95% of the designated coverage area for a radio installed in a vehicle with an external antenna. (O)
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  coverageArea : Nat
  designatedArea : Nat
  time : Nat
  deriving DecidableEq, Repr

structure Output where
  levelOfCoverage : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.coverageArea ∧ 0 < i.designatedArea ∧ 0 < i.time
  post := fun i o => o.levelOfCoverage = (i.coverageArea * 95 / 100) ∧
                     (o.levelOfCoverage * i.time / i.designatedArea * 95 / 100 ≥ 95 * 95 / 100)

example : Spec.pre { coverageArea := 100, designatedArea := 100, time := 100 } ∧
          Spec.post { coverageArea := 100, designatedArea := 100, time := 100 }
                    { levelOfCoverage := 95 } := by
  unfold Spec; decide
