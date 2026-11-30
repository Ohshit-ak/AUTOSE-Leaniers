import ContractForge
open ContractForge

-- 5.2.3.9: 5.2.3.9 Switch off shall be soft so that the Cab radio completes the following housekeeping functions before actually switching off: (M) controlled termination of a current call; deregister train number (where applicable); store required data; confirmation of Railway emergency calls (see section 13).

-- L0 spec

structure Input where
  currentCall : Bool
  trainNumber : Option String
  requiredData : List String
  emergencyCalls : List String
  deriving DecidableEq, Repr

structure Output where
  currentCallTerminated : Bool
  trainNumberDeregistered : Bool
  requiredDataStored : Bool
  emergencyCallsConfirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentCall ∨ i.trainNumber.isSome ∨ i.requiredData.length > 0 ∨ i.emergencyCalls.length > 0
  post := fun i o => (o.currentCallTerminated ↔ i.currentCall) ∧
                     (o.trainNumberDeregistered ↔ i.trainNumber.isSome) ∧
                     (o.requiredDataStored ↔ i.requiredData.length > 0) ∧
                     (o.emergencyCallsConfirmed ↔ i.emergencyCalls.length > 0)

example : Spec.pre { currentCall := true, trainNumber := some "1234", requiredData := ["data1"], emergencyCalls := ["call1"] } ∧
          Spec.post { currentCall := true, trainNumber := some "1234", requiredData := ["data1"], emergencyCalls := ["call1"] }
                    { currentCallTerminated := true, trainNumberDeregistered := true, requiredDataStored := true, emergencyCallsConfirmed := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { currentCallTerminated := decide (x.currentCall),
    trainNumberDeregistered := decide (x.trainNumber.isSome),
    requiredDataStored := decide (x.requiredData.length > 0),
    emergencyCallsConfirmed := decide (x.emergencyCalls.length > 0) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
