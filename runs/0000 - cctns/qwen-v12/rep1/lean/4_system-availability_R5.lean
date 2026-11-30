import ContractForge
open ContractForge

-- 4/system-availability/R5: In the event of any software or hardware failure, it must be possible to restore the System (with inline synchronization) within no more than <xx> hours.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  failedAttempts : Nat
  systemState    : String
  deriving DecidableEq, Repr

structure Output where
  restored       : Bool
  systemState    : String
  recoveryTime   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.failedAttempts
  post := fun i o =>
    o.restored = true ↔
    (i.failedAttempts + 1 ≤ 24 ∧
     o.systemState = i.systemState ∧
     1 ≤ o.recoveryTime ∧ o.recoveryTime ≤ 24)

example : Spec.pre { failedAttempts := 2, systemState := "running" } ∧
          Spec.post { failedAttempts := 2, systemState := "running" }
                    { restored := true, systemState := "running", recoveryTime := 12 } := by
  unfold Spec; decide
