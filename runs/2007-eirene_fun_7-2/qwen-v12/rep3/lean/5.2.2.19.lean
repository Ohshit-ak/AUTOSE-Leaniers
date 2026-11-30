import ContractForge
open ContractForge

-- 5.2.2.19: 5.2.2.19 If a train-borne recorder is connected to the Cab radio, details of the activation, termination and any failures of the emergency function shall be sent to the train-borne recorder as each event occurs. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  emergencyActivation : Nat
  emergencyTermination : Nat
  emergencyFailure    : Nat
  trainBorneRecorder  : Bool
  deriving DecidableEq, Repr

structure Output where
  trainBorneRecorder  : Bool
  emergencyActivation : Nat
  emergencyTermination : Nat
  emergencyFailure    : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainBorneRecorder
  post := fun i o =>
    o.trainBorneRecorder = i.trainBorneRecorder ∧
    o.emergencyActivation = i.emergencyActivation ∧
    o.emergencyTermination = i.emergencyTermination ∧
    o.emergencyFailure = i.emergencyFailure

example : Spec.pre { emergencyActivation := 1, emergencyTermination := 2, emergencyFailure := 3, trainBorneRecorder := true } ∧
          Spec.post { emergencyActivation := 1, emergencyTermination := 2, emergencyFailure := 3, trainBorneRecorder := true }
                    { emergencyActivation := 1, emergencyTermination := 2, emergencyFailure := 3, trainBorneRecorder := true } := by
  unfold Spec; decide
