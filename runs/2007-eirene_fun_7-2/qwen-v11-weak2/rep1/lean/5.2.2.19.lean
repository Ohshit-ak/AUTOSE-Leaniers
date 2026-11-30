import ContractForge
open ContractForge

-- 5.2.2.19: 5.2.2.19 If a train-borne recorder is connected to the Cab radio, details of the activation, termination and any failures of the emergency function shall be sent to the train-borne recorder as each event occurs. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  emergencyActivation : Nat
  emergencyTermination : Nat
  emergencyFailure    : Nat
  trainBorneRecorder   : List String
  deriving DecidableEq, Repr

structure Output where
  emergencyActivation : Nat
  emergencyTermination : Nat
  emergencyFailure    : Nat
  trainBorneRecorder   : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.emergencyActivation > 5 ∧ i.emergencyTermination > 5 ∧ i.emergencyFailure > 5
  post := fun i o => (o.emergencyActivation = i.emergencyActivation ∧
                      o.emergencyTermination = i.emergencyTermination ∧
                      o.emergencyFailure = i.emergencyFailure ∧
                      o.trainBorneRecorder.length = 3 ∧
                      o.trainBorneRecorder.contains "Activation" = true ∧
                      o.trainBorneRecorder.contains "Termination" = true ∧
                      o.trainBorneRecorder.contains "Failure" = true)

example : Spec.pre { emergencyActivation := 6, emergencyTermination := 7, emergencyFailure := 8,
                     trainBorneRecorder := ["Activation", "Termination", "Failure"] } ∧
          Spec.post { emergencyActivation := 6, emergencyTermination := 7, emergencyFailure := 8,
                      trainBorneRecorder := ["Activation", "Termination", "Failure"] }
                    { emergencyActivation := 6, emergencyTermination := 7, emergencyFailure := 8,
                      trainBorneRecorder := ["Activation", "Termination", "Failure"] } := by
  unfold Spec; decide
