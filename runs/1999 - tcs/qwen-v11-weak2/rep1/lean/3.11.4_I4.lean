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
  newAttempts : Nat
  totalMaintenance : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failedAttempts < i.totalMaintenance
  post := fun i o => (o.succeeded = true ↔ i.failedAttempts + 1 < i.totalMaintenance) ∧
                     (o.succeeded = false → o.newAttempts = i.failedAttempts + 1) ∧
                     o.totalMaintenance = i.totalMaintenance

example : Spec.pre { failedAttempts := 3, totalMaintenance := 10 } ∧
          Spec.post { failedAttempts := 3, totalMaintenance := 10 }
                    { succeeded := true, newAttempts := 4, totalMaintenance := 10 } := by
  unfold Spec; decide
