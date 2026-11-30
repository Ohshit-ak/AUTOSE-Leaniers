import ContractForge
open ContractForge

-- 2.9.2.1/I1: Data flow. Data from detectors must be stored in the most effective method permitted by available technology. Astronomical data is often detector readout limited so that disk access and data transfer times are not significant. Maximum acceptable readout time for detector data is very dependent on detector type and size as well as the intended application: For focusing and related activities, maximum acceptable detector readout time is about 0.1 sec, though only a portion of the detector may be read during that time. For mosaicked, large optical detectors, a full readout of the detector must be done in about 2 or 3 minutes.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  detectorType : String
  detectorSize : Nat
  operation    : String
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  operation     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.operation = "focusing and related activities" ↔ o.elapsedMicros ≤ 100000) ∧
                     (o.operation = "mosaicked, large optical detectors" ↔ o.elapsedMicros ≤ 180000000)

example : Spec.pre { detectorType := "CCD", detectorSize := 1024, operation := "focusing and related activities" } ∧ Spec.post { detectorType := "CCD", detectorSize := 1024, operation := "focusing and related activities" } { elapsedMicros := 100001, operation := "mosaicked, large optical detectors" } := by
  unfold Spec; decide
