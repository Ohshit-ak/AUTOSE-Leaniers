import ContractForge
open ContractForge

-- 5.2.2.19: 5.2.2.19 If a train-borne recorder is connected to the Cab radio, details of the activation, termination and any failures of the emergency function shall be sent to the train-borne recorder as each event occurs. (M)

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { trainBorneRecorder := x.trainBorneRecorder,
    emergencyActivation := x.emergencyActivation,
    emergencyTermination := x.emergencyTermination,
    emergencyFailure := x.emergencyFailure }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
