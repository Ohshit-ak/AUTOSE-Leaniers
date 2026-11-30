import ContractForge
open ContractForge

-- 5.2.2.57: 5.2.2.57 If a train-borne recorder is connected to the Cab radio, details of an incoming Railway emergency call shall be transmitted to the train-borne recorder for recording, see section 5.8. (M) Confirm receipt of Railway emergency call
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  recorderConnected : Bool
  incomingCall      : Bool
  deriving DecidableEq, Repr

structure Output where
  confirmed         : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.recorderConnected = true ∧ i.incomingCall = true
  post := fun i o => o.confirmed = true

example : Spec.pre { recorderConnected := true, incomingCall := true } ∧
          Spec.post { recorderConnected := true, incomingCall := true }
                    { confirmed := true } := by
  unfold Spec; decide
