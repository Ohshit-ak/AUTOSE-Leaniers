import ContractForge
open ContractForge

-- 3.5.6.2/S3: Subsystems must be able to detect such danger and report it appropriately.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  subsystemStatus : String
  dangerDetected  : Bool
  deriving DecidableEq, Repr

structure Output where
  reportGenerated : Bool
  dangerLevel     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystemStatus ≠ "" ∧ i.dangerDetected = true
  post := fun i o => o.reportGenerated = true ∧
                     (o.dangerLevel = 1 ↔ i.dangerDetected = true) ∧
                     (o.dangerLevel > 1 ↔ i.dangerDetected = true ∧ i.subsystemStatus = "critical")

example : Spec.pre { subsystemStatus := "a", dangerDetected := true } ∧ Spec.post { subsystemStatus := "a", dangerDetected := true } { reportGenerated := true, dangerLevel := 1 } := by
  unfold Spec; decide
