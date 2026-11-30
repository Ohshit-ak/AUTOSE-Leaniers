import ContractForge
open ContractForge

-- 5.2.2iii: 5.2.2iii Replacing the handset either: (M) cancels the call; or transfers the call to the loudspeaker at the initial volume.

-- L0 spec

structure Input where
  handsetState : String
  initialVolume : Nat
  deriving DecidableEq, Repr

structure Output where
  callStatus : String
  volume     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.handsetState = "M" ∨ i.handsetState = "T"
  post := fun i o => (o.callStatus = "Cancelled" ↔ i.handsetState = "M") ∧
                     (o.callStatus = "Transferred" ↔ i.handsetState = "T") ∧
                     (o.callStatus = "Cancelled" → o.volume = i.initialVolume) ∧
                     (o.callStatus = "Transferred" → o.volume = i.initialVolume)

example : Spec.pre { handsetState := "M", initialVolume := 5 } ∧
          Spec.post { handsetState := "M", initialVolume := 5 }
                    { callStatus := "Cancelled", volume := 5 } := by
  unfold Spec; decide

example : Spec.pre { handsetState := "T", initialVolume := 5 } ∧
          Spec.post { handsetState := "T", initialVolume := 5 }
                    { callStatus := "Transferred", volume := 5 } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { callStatus := if x.handsetState = "M" then "Cancelled" else if x.handsetState = "T" then "Transferred" else "Unknown",
    volume := if x.handsetState = "M" then x.initialVolume else x.initialVolume }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
