import ContractForge
open ContractForge

-- 3.2.3.1/S1: The TCS shall have the functionality to process payload product data from Electro Optical (EO), Infrared (IR), and Synthetic Aperture Radar (SAR) payloads. [SSS182] This functionality, as a minimum, shall include: formatting, storing, internally routing, and recording the video [SSS190]; creating and storing a freeze frame of the video [SSS191]; retrieving and displaying the video [SSS192]; printing a hard copy of freeze frame video [SSS193]; and processing digital imagery for export and dissemination [SSS194].
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  payloadType : String
  videoData   : String
  freezeFrame : String
  deriving DecidableEq, Repr

structure Output where
  formatted  : String
  stored     : String
  routed     : String
  recorded   : String
  freezeFrameStored : String
  videoDisplayed : Bool
  freezeFramePrinted : Bool
  digitalImageryProcessed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloadType ∈ ["EO", "IR", "SAR"]
  post := fun i o => 
    (o.formatted = i.videoData ∧ o.stored = i.videoData ∧ o.routed = i.videoData ∧ o.recorded = i.videoData) ∧
    (o.freezeFrameStored = i.freezeFrame ∧ o.videoDisplayed = true ∧ o.freezeFramePrinted = true) ∧
    o.digitalImageryProcessed = true

example : Spec.pre { payloadType := "EO", videoData := "video123", freezeFrame := "freeze456" } ∧
          Spec.post { payloadType := "EO", videoData := "video123", freezeFrame := "freeze456" }
                     { formatted := "video123", stored := "video123", routed := "video123", recorded := "video123",
                       freezeFrameStored := "freeze456", videoDisplayed := true, freezeFramePrinted := true,
                       digitalImageryProcessed := true } := by
  unfold Spec; decide
