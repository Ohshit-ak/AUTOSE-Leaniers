import ContractForge
open ContractForge

-- 5.2.2iii: 5.2.2iii Replacing the handset either: (M) cancels the call; or transfers the call to the loudspeaker at the initial volume.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  handsetState : String
  callActive   : Bool
  loudspeakerVolume : Nat
  deriving DecidableEq, Repr

structure Output where
  handsetState : String
  callActive   : Bool
  loudspeakerVolume : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.handsetState ∈ ["M", "L"] ∧ i.callActive
  post := fun i o => (o.handsetState = "M" ↔ i.handsetState = "M" ∧ i.callActive) ∧
                     (o.handsetState = "L" ↔ i.handsetState = "M" ∧ i.callActive) ∧
                     (o.callActive = false ↔ i.callActive) ∧
                     (o.loudspeakerVolume = i.loudspeakerVolume ↔ i.handsetState = "M") ∧
                     (o.loudspeakerVolume = i.loudspeakerVolume + 1 ↔ i.handsetState = "L")

example : Spec.pre { handsetState := "M", callActive := true, loudspeakerVolume := 5 } ∧
          Spec.post { handsetState := "M", callActive := true, loudspeakerVolume := 5 }
                    { handsetState := "M", callActive := false, loudspeakerVolume := 5 } := by
  unfold Spec; decide
