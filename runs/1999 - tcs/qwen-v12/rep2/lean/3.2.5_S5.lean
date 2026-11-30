import ContractForge
open ContractForge

-- 3.2.5/S5: The TCS shall have the capability to interoperate with a data server to receive, extract, and push intelligence data. [SSS212] The TCS shall have the capability to use cable to deliver live video imagery in multiple locations. [SSS213] The TCS shall have the ability to interface with Service specific ground and airborne Ultra High Frequency (UHF), Very High Frequency (VHF), UHF/VHF, and High Frequency (HF) radios for digital message transmission while using the same radios for record traffic. [SSS214] Record traffic is defined as operational/voice communications.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  videoImagery : List String
  recordTraffic : List String
  uhfVhfUhfVhfHfRadios : List String
  deriving DecidableEq, Repr

structure Output where
  videoImageryDelivered : Bool
  recordTrafficReceived : Bool
  communicationTransmitted : Bool
  communicationRecorded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.videoImagery.length > 0 ∧ i.recordTraffic.length > 0 ∧
                   i.uhfVhfUhfVhfHfRadios.length > 0
  post := fun i o =>
    (o.videoImageryDelivered = true ↔ i.videoImagery.length > 0) ∧
    (o.recordTrafficReceived = true ↔ i.recordTraffic.length > 0) ∧
    (o.communicationTransmitted = true ↔ i.uhfVhfUhfVhfHfRadios.length > 0) ∧
    (o.communicationRecorded = true ↔ i.uhfVhfUhfVhfHfRadios.length > 0)

example : Spec.pre { videoImagery := ["vid1", "vid2"], recordTraffic := ["rec1", "rec2"], uhfVhfUhfVhfHfRadios := ["radio1", "radio2"] } ∧
          Spec.post { videoImagery := ["vid1", "vid2"], recordTraffic := ["rec1", "rec2"], uhfVhfUhfVhfHfRadios := ["radio1", "radio2"] }
                    { videoImageryDelivered := true, recordTrafficReceived := true, communicationTransmitted := true, communicationRecorded := true } := by
  unfold Spec; decide
