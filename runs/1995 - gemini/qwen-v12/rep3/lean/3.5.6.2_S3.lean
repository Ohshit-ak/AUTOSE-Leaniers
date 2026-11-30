import ContractForge
open ContractForge

-- 3.5.6.2/S3: Subsystems must be able to detect such danger and report it appropriately.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  dangerDetected : Bool
  deriving DecidableEq, Repr

structure Output where
  dangerReported : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dangerDetected = true
  post := fun i o => o.dangerReported = true

example : Spec.pre { dangerDetected := true } ∧ Spec.post { dangerDetected := true }
          { dangerReported := true } := by
  unfold Spec; decide
