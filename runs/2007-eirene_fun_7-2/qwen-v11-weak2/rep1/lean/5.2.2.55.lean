import ContractForge
open ContractForge

-- 5.2.2.55: 5.2.2.55 If the train moves out of the group or broadcast call area whilst the call is in progress, an audible and visual indication of the loss of call shall be provided to the driver. (M) Receive incoming Railway emergency call
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  trainInCallArea : Bool
  trainMoved : Bool
  deriving DecidableEq, Repr

structure Output where
  audibleIndication : Bool
  visualIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainInCallArea = true
  post := fun i o => (o.audibleIndication = true ∧ o.visualIndication = true) ↔ i.trainMoved = true

example : Spec.pre { trainInCallArea := true, trainMoved := false } ∧
          Spec.post { trainInCallArea := true, trainMoved := false }
                    { audibleIndication := false, visualIndication := false } := by
  unfold Spec; decide

example : Spec.pre { trainInCallArea := true, trainMoved := true } ∧
          Spec.post { trainInCallArea := true, trainMoved := true }
                    { audibleIndication := true, visualIndication := true } := by
  unfold Spec; decide
