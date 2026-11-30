import ContractForge
open ContractForge

-- 3.2.5/S5: The TCS shall have the capability to interoperate with a data server to receive, extract, and push intelligence data. [SSS212] The TCS shall have the capability to use cable to deliver live video imagery in multiple locations. [SSS213] The TCS shall have the ability to interface with Service specific ground and airborne Ultra High Frequency (UHF), Very High Frequency (VHF), UHF/VHF, and High Frequency (HF) radios for digital message transmission while using the same radios for record traffic. [SSS214] Record traffic is defined as operational/voice communications.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  videoImagery : List String
  intelligenceData : List String
  deriving DecidableEq, Repr

structure Output where
  videoImagerySent : List String
  intelligenceDataReceived : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.videoImagery ≠ [] ∧ i.intelligenceData ≠ []
  post := fun i o => o.videoImagerySent = i.videoImagery ∧
                     o.intelligenceDataReceived = i.intelligenceData

example : Spec.pre { videoImagery := ["img1", "img2"], intelligenceData := ["data1", "data2"] } ∧
          Spec.post { videoImagery := ["img1", "img2"], intelligenceData := ["data1", "data2"] }
                    { videoImagerySent := ["img1", "img2"], intelligenceDataReceived := ["data1", "data2"] } := by
  unfold Spec; decide
