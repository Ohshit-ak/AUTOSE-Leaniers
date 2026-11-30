import ContractForge
open ContractForge

-- 5.2.2.55: 5.2.2.55 If the train moves out of the group or broadcast call area whilst the call is in progress, an audible and visual indication of the loss of call shall be provided to the driver. (M) Receive incoming Railway emergency call

-- L0 spec

structure Input where
  trainMoved : Bool
  callInProgress : Bool
  callArea : Bool
  deriving DecidableEq, Repr

structure Output where
  audibleIndication : Bool
  visualIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callInProgress = true ∧ i.callArea = true
  post := fun i o => (o.audibleIndication = true ∧ o.visualIndication = true) ↔ i.trainMoved = true

example : Spec.pre { trainMoved := false, callInProgress := true, callArea := true } ∧ Spec.post { trainMoved := false, callInProgress := true, callArea := true } { audibleIndication := true, visualIndication := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { audibleIndication := x.trainMoved, visualIndication := x.trainMoved }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
