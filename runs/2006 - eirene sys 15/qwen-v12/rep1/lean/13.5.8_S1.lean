import ContractForge
open ContractForge

-- 13.5.8/S1: In the case of Cab radio, details of the confirmation shall be passed to the train borne recorder if a train borne recorder is connected to the Cab radio.
-- compiles: True · rejects_bad_example: True · checked: True

structure CabRadio where
  isConnected : Bool
  deriving DecidableEq, Repr

structure Confirmation where
  details : String
  deriving DecidableEq, Repr

structure Input where
  isCabConnected : Bool
  confirmation   : Confirmation
  trainBorneRecorder : Option Bool
  deriving DecidableEq, Repr

structure Output where
  confirmation : Confirmation
  trainBorneRecorderDetails : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isCabConnected = true
  post := fun i o => o.confirmation = i.confirmation ∧
                     (o.trainBorneRecorderDetails = some i.confirmation.details ↔
                      i.trainBorneRecorder = some true)

example : Spec.pre { isCabConnected := true, confirmation := { details := "Emergency" },
                     trainBorneRecorder := some true } ∧
          Spec.post { isCabConnected := true, confirmation := { details := "Emergency" },
                      trainBorneRecorder := some true }
                    { confirmation := { details := "Emergency" }, trainBorneRecorderDetails := some "Emergency" } := by
  unfold Spec; decide
