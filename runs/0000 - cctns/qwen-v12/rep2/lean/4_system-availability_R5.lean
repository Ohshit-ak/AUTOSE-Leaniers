import ContractForge
open ContractForge

-- 4/system-availability/R5: In the event of any software or hardware failure, it must be possible to restore the System (with inline synchronization) within no more than <xx> hours.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Output where
  failedAttempts : Nat
  restored       : Bool
  timeToRestore  : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failedAttempts < 24
  post := fun i o => o.restored = true ∧
                     o.failedAttempts = i.failedAttempts + 1 ∧
                     0 < o.timeToRestore ∧ o.timeToRestore ≤ 24

example : Spec.pre { failedAttempts := 0 } ∧
          Spec.post { failedAttempts := 0 }
                    { restored := true, failedAttempts := 1, timeToRestore := 12 } := by
  unfold Spec; decide
