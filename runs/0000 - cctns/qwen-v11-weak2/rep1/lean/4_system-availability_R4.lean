import ContractForge
open ContractForge

-- 4/system-availability/R4: The number of incidents of unplanned downtime for the System must not exceed <x> per <rolling three month period>.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  downtimeCount : Nat
  periodStart : Nat
  periodEnd : Nat
  deriving DecidableEq, Repr

structure Output where
  downtimeCount : Nat
  periodStart : Nat
  periodEnd : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.downtimeCount ≤ 3
  post := fun i o => o.downtimeCount = i.downtimeCount ∧
                     o.periodStart = i.periodStart ∧
                     o.periodEnd = i.periodEnd

example : Spec.pre { downtimeCount := 2, periodStart := 1, periodEnd := 3 } ∧
          Spec.post { downtimeCount := 2, periodStart := 1, periodEnd := 3 }
                    { downtimeCount := 2, periodStart := 1, periodEnd := 3 } := by
  unfold Spec; decide
