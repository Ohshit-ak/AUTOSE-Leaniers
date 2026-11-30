import ContractForge
open ContractForge

-- 5.2.2iii: 5.2.2iii Replacing the handset either: (M) cancels the call; or transfers the call to the loudspeaker at the initial volume.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  handsetState : String
  callCancelled : Bool
  loudspeakerVolume : Nat
  deriving DecidableEq, Repr

structure Output where
  handsetState : String
  callCancelled : Bool
  loudspeakerVolume : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.handsetState = "active" ∧ 0 < i.loudspeakerVolume
  post := fun i o => (o.callCancelled = true ↔ i.callCancelled = true) ∧
                     (o.handsetState = "inactive" ↔ i.callCancelled = true) ∧
                     (o.loudspeakerVolume = i.loudspeakerVolume ∧
                      o.callCancelled = false →
                      o.handsetState = "active" ∧ o.loudspeakerVolume = i.loudspeakerVolume) ∧
                     (o.handsetState = "active" ∧ o.callCancelled = false ∧ o.loudspeakerVolume = i.loudspeakerVolume →
                      false)

example : Spec.pre { handsetState := "active", callCancelled := false, loudspeakerVolume := 7 } ∧ Spec.post { handsetState := "active", callCancelled := false, loudspeakerVolume := 7 } { handsetState := "active", callCancelled := false, loudspeakerVolume := 0 } := by
  unfold Spec; decide
