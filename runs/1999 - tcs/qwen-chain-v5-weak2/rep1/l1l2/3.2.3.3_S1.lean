import ContractForge
open ContractForge

-- 3.2.3.3/S1: The TCS shall have the functionality to conduct limited exploitation, to include voice and textual reporting for spot and mission objectives, on the payload product data. [SSS200] Limited exploitation, as a minimum, will include image enhancement and annotation.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { voiceReport := if x.spotObjective then "Voice report for spot objective" else "",
    textualReport := if x.missionObjective then "Textual report for mission objective" else "",
    enhancedImage := if x.spotObjective then "Enhanced image for spot objective" else "",
    annotatedImage := if x.missionObjective then "Annotated image for mission objective" else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
