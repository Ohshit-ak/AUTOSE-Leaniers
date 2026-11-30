import ContractForge
open ContractForge

-- 5.2.2.55: 5.2.2.55 If the train moves out of the group or broadcast call area whilst the call is in progress, an audible and visual indication of the loss of call shall be provided to the driver. (M) Receive incoming Railway emergency call
-- compiles: True · rejects_bad_example: None · checked: True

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
