import ContractForge
open ContractForge

-- 3.5.6.2/S3: Subsystems must be able to detect such danger and report it appropriately.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  dangerDetected : Bool
  reportSent     : Bool
  reportRequired : Bool
  deriving DecidableEq, Repr

structure Output where
  dangerDetected : Bool
  reportSent     : Bool
  reportStatus   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dangerDetected = true
  post := fun i o => (o.dangerDetected = i.dangerDetected) ∧
                     (o.reportSent = true ↔ o.reportStatus = "Reported") ∧
                     (o.reportSent = false → o.reportStatus = "Not Reported") ∧
                     (i.reportRequired = true → o.reportSent = true)

example : Spec.pre { dangerDetected := true, reportSent := false, reportRequired := true } ∧ Spec.post { dangerDetected := true, reportSent := false, reportRequired := true } { dangerDetected := true, reportSent := true, reportStatus := "Reported" } := by
  unfold Spec; decide
