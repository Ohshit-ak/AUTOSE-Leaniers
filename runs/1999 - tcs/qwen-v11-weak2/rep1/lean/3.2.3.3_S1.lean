import ContractForge
open ContractForge

-- 3.2.3.3/S1: The TCS shall have the functionality to conduct limited exploitation, to include voice and textual reporting for spot and mission objectives, on the payload product data. [SSS200] Limited exploitation, as a minimum, will include image enhancement and annotation.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  payloadData : String
  spotObjective : Bool
  missionObjective : Bool
  deriving DecidableEq, Repr

structure Output where
  voiceReport : String
  textualReport : String
  enhancedImage : String
  annotatedImage : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloadData ≠ "" ∧ (i.spotObjective ∨ i.missionObjective)
  post := fun i o => (o.voiceReport ≠ "" ↔ i.spotObjective) ∧
                     (o.textualReport ≠ "" ↔ i.missionObjective) ∧
                     (o.enhancedImage ≠ "" ↔ i.spotObjective) ∧
                     (o.annotatedImage ≠ "" ↔ i.missionObjective)

example : Spec.pre { payloadData := "data123", spotObjective := true, missionObjective := false } ∧
          Spec.post { payloadData := "data123", spotObjective := true, missionObjective := false }
                    { voiceReport := "Voice report for spot objective", textualReport := "", enhancedImage := "Enhanced image for spot objective", annotatedImage := "" } := by
  unfold Spec; decide
