import ContractForge
open ContractForge

-- 5.2.2.55: 5.2.2.55 If the train moves out of the group or broadcast call area whilst the call is in progress, an audible and visual indication of the loss of call shall be provided to the driver. (M) Receive incoming Railway emergency call

-- L0 spec

structure Input where
  trainMoved : Bool
  callInProgress : Bool
  callArea : Bool
  audibleIndication : Bool
  visualIndication : Bool
  deriving DecidableEq, Repr

structure Output where
  audibleIndication : Bool
  visualIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callInProgress = true ∧ i.callArea = true
  post := fun i o => (o.audibleIndication = true ↔ i.trainMoved = true) ∧
                     (o.visualIndication = true ↔ i.trainMoved = true) ∧
                     (o.audibleIndication = i.audibleIndication ∧ o.visualIndication = i.visualIndication) ↔
                     (i.trainMoved = false)

example : Spec.pre { trainMoved := false, callInProgress := true, callArea := true, audibleIndication := false, visualIndication := false } ∧
          Spec.post { trainMoved := false, callInProgress := true, callArea := true, audibleIndication := false, visualIndication := false }
                    { audibleIndication := false, visualIndication := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { audibleIndication := decide (x.trainMoved = true), visualIndication := decide (x.trainMoved = true) }
