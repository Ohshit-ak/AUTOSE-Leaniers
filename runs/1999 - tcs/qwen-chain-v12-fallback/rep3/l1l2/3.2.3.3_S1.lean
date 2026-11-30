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
  enhancedImage : String
  annotation : String
  report : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloadData ≠ "" ∧ (i.spotObjective ∨ i.missionObjective)
  post := fun i o => (o.enhancedImage ≠ "" ↔ i.spotObjective ∨ i.missionObjective) ∧
                     (o.annotation ≠ "" ↔ i.spotObjective ∨ i.missionObjective) ∧
                     (o.report ≠ "" ↔ i.spotObjective ∨ i.missionObjective) ∧
                     (o.enhancedImage = i.payloadData ↔ i.spotObjective) ∧
                     (o.annotation = i.payloadData ↔ i.missionObjective) ∧
                     (o.report = i.payloadData ↔ i.spotObjective ∨ i.missionObjective)

example : Spec.pre { payloadData := "image", spotObjective := true, missionObjective := false } ∧ Spec.post { payloadData := "image", spotObjective := true, missionObjective := false } { enhancedImage := "image", annotation := "a", report := "image" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { enhancedImage := if x.spotObjective then x.payloadData else x.payloadData,
    annotation := if x.missionObjective then x.payloadData else x.payloadData,
    report := if x.spotObjective ∨ x.missionObjective then x.payloadData else x.payloadData }
