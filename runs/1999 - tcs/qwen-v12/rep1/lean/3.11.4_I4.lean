import ContractForge
open ContractForge

-- 3.11.4/I4: TCM denotes Total Corrective Maintenance
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  failedAttempts : Nat
  totalMaintenance : Nat
  deriving DecidableEq, Repr

structure Output where
  succeeded : Bool
  totalMaintenance : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failedAttempts < 3
  post := fun i o => (o.succeeded = true ↔ i.failedAttempts < 3) ∧
                     (o.succeeded = true → o.totalMaintenance = i.totalMaintenance + 1) ∧
                     (o.succeeded = false → o.totalMaintenance = i.totalMaintenance)

example : Spec.pre { failedAttempts := 2, totalMaintenance := 10 } ∧
          Spec.post { failedAttempts := 2, totalMaintenance := 10 }
                    { succeeded := true, totalMaintenance := 11 } := by
  unfold Spec; decide
