import ContractForge
open ContractForge

-- 3.2.3.1/S1: The TCS shall have the functionality to process payload product data from Electro Optical (EO), Infrared (IR), and Synthetic Aperture Radar (SAR) payloads. [SSS182] This functionality, as a minimum, shall include: formatting, storing, internally routing, and recording the video [SSS190]; creating and storing a freeze frame of the video [SSS191]; retrieving and displaying the video [SSS192]; printing a hard copy of freeze frame video [SSS193]; and processing digital imagery for export and dissemination [SSS194].
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  video : String
  freezeFrame : String
  deriving DecidableEq, Repr

structure Output where
  formatted : String
  stored : Bool
  routed : Bool
  recorded : Bool
  freezeFrameStored : Bool
  videoRetrieved : Bool
  freezeFramePrinted : Bool
  imageryProcessed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.video ≠ "" ∧ i.freezeFrame ≠ ""
  post := fun i o => o.formatted = i.video ∧
                     o.stored = true ∧
                     o.routed = true ∧
                     o.recorded = true ∧
                     o.freezeFrameStored = true ∧
                     o.videoRetrieved = true ∧
                     o.freezeFramePrinted = true ∧
                     o.imageryProcessed = true

example : Spec.pre { video := "EO_video", freezeFrame := "IR_freezeFrame" } ∧
          Spec.post { video := "EO_video", freezeFrame := "IR_freezeFrame" }
                    { formatted := "EO_video", stored := true, routed := true, recorded := true,
                      freezeFrameStored := true, videoRetrieved := true, freezeFramePrinted := true,
                      imageryProcessed := true } := by
  unfold Spec; decide
