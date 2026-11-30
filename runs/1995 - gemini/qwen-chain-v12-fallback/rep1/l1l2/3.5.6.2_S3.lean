import ContractForge
open ContractForge

-- 3.5.6.2/S3: Subsystems must be able to detect such danger and report it appropriately.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { dangerDetected := x.dangerDetected,
    reportSent := if x.reportRequired = true then true else false,
    reportStatus := if x.reportSent then "Reported" else "Not Reported" }
