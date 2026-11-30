import ContractForge
open ContractForge

-- 13.5.8/S1: In the case of Cab radio, details of the confirmation shall be passed to the train borne recorder if a train borne recorder is connected to the Cab radio.

-- L0 spec

structure Input where
  cabRadioConnected : Bool
  trainBorneRecorderConnected : Bool
  confirmationDetails : String
  deriving DecidableEq, Repr

structure Output where
  trainBorneRecorderConnected : Bool
  confirmationDetailsRecorded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabRadioConnected ∧ i.confirmationDetails ≠ ""
  post := fun i o => (o.trainBorneRecorderConnected = i.trainBorneRecorderConnected) ∧
                     (o.confirmationDetailsRecorded = i.trainBorneRecorderConnected)

example : Spec.pre { cabRadioConnected := true, trainBorneRecorderConnected := true,
                     confirmationDetails := "Emergency call confirmed." } ∧
          Spec.post { cabRadioConnected := true, trainBorneRecorderConnected := true,
                      confirmationDetails := "Emergency call confirmed." }
                    { trainBorneRecorderConnected := true, confirmationDetailsRecorded := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { trainBorneRecorderConnected := x.trainBorneRecorderConnected,
    confirmationDetailsRecorded := x.trainBorneRecorderConnected }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
