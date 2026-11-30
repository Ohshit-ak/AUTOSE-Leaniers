import ContractForge
open ContractForge

-- 3.11.4/I4: TCM denotes Total Corrective Maintenance
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Output where
  succeeded : Bool
  newAttempts : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failedAttempts < 3
  post := fun i o => o.succeeded ↔ i.failedAttempts + 1 < 3 ∧
                     o.newAttempts = i.failedAttempts + 1

example : Spec.pre { failedAttempts := 2 } ∧ Spec.post { failedAttempts := 2 } { succeeded := false, newAttempts := 3 } := by
  unfold Spec; decide
