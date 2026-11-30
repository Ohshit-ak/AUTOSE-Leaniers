import ContractForge
open ContractForge

-- 13.5.8/S1: In the case of Cab radio, details of the confirmation shall be passed to the train borne recorder if a train borne recorder is connected to the Cab radio.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { confirmation := x.confirmation,
    trainBorneRecorderDetails := if x.trainBorneRecorder = some true then some x.confirmation.details else none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
