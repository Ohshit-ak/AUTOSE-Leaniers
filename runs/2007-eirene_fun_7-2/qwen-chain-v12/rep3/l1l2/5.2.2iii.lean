import ContractForge
open ContractForge

-- 5.2.2iii: 5.2.2iii Replacing the handset either: (M) cancels the call; or transfers the call to the loudspeaker at the initial volume.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { handsetState := if x.callCancelled = true then "inactive" else "active",
    callCancelled := decide (x.callCancelled = true),
    loudspeakerVolume := 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
