import ContractForge
open ContractForge

-- 4/system-availability/R4: The number of incidents of unplanned downtime for the System must not exceed <x> per <rolling three month period>.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  incidents : Nat
  rollingPeriod : Nat
  deriving DecidableEq, Repr

structure Output where
  incidents : Nat
  rollingPeriod : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.incidents ≤ i.rollingPeriod
  post := fun i o => o.incidents = i.incidents ∧
                     o.rollingPeriod = i.rollingPeriod

example : Spec.pre { incidents := 2, rollingPeriod := 6 } ∧
          Spec.post { incidents := 2, rollingPeriod := 6 }
                    { incidents := 2, rollingPeriod := 6 } := by
  unfold Spec; decide
