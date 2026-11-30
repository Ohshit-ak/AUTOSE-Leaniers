import ContractForge
open ContractForge

-- 4/system-availability/R4: The number of incidents of unplanned downtime for the System must not exceed <x> per <rolling three month period>.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  incidents : Nat
  deriving DecidableEq, Repr

structure Output where
  incidents : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.incidents ≤ 3
  post := fun i o => o.incidents = i.incidents ∧ i.incidents ≤ 3

example : Spec.pre { incidents := 2 } ∧ Spec.post { incidents := 2 } { incidents := 2 } := by
  unfold Spec; decide
