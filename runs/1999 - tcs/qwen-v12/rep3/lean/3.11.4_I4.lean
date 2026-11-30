import ContractForge
open ContractForge

-- 3.11.4/I4: TCM denotes Total Corrective Maintenance
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  totalCorrectiveMaintenance : Nat
  deriving DecidableEq, Repr

structure Output where
  totalCorrectiveMaintenance : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.totalCorrectiveMaintenance > 0
  post := fun i o => o.totalCorrectiveMaintenance = i.totalCorrectiveMaintenance

example : Spec.pre { totalCorrectiveMaintenance := 5 } ∧
          Spec.post { totalCorrectiveMaintenance := 5 } { totalCorrectiveMaintenance := 5 } := by
  unfold Spec; decide
