import ContractForge
open ContractForge

-- 5.2.2.55: 5.2.2.55 If the train moves out of the group or broadcast call area whilst the call is in progress, an audible and visual indication of the loss of call shall be provided to the driver. (M) Receive incoming Railway emergency call

-- L0 spec

structure Input where
  trainMoved : Bool
  inCall     : Bool
  inGroupCallArea : Bool
  inBroadcastCallArea : Bool
  deriving DecidableEq, Repr

structure Output where
  audibleIndication : Bool
  visualIndication  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.inCall ∧ (i.inGroupCallArea ∨ i.inBroadcastCallArea)
  post := fun i o => (i.trainMoved → (o.audibleIndication = true ∧ o.visualIndication = true)) ∧
                     (¬i.trainMoved → o.audibleIndication = false ∧ o.visualIndication = false)

example : Spec.pre { trainMoved := false, inCall := true, inGroupCallArea := true, inBroadcastCallArea := false } ∧
          Spec.post { trainMoved := false, inCall := true, inGroupCallArea := true, inBroadcastCallArea := false }
                    { audibleIndication := false, visualIndication := false } := by
  unfold Spec; decide

example : Spec.pre { trainMoved := true, inCall := true, inGroupCallArea := true, inBroadcastCallArea := false } ∧
          Spec.post { trainMoved := true, inCall := true, inGroupCallArea := true, inBroadcastCallArea := false }
                    { audibleIndication := true, visualIndication := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { audibleIndication := if x.trainMoved then true else false,
    visualIndication := if x.trainMoved then true else false }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
