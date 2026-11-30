import ContractForge
open ContractForge

-- 5.2.3.9: 5.2.3.9 Switch off shall be soft so that the Cab radio completes the following housekeeping functions before actually switching off: (M) controlled termination of a current call; deregister train number (where applicable); store required data; confirmation of Railway emergency calls (see section 13).

-- L0 spec

structure Input where
  currentCall : Bool
  trainNumberRegistered : Bool
  requiredData : String
  emergencyCall : Bool
  deriving DecidableEq, Repr

structure Output where
  currentCallTerminated : Bool
  trainNumberDeregistered : Bool
  requiredDataStored : Bool
  emergencyCallConfirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentCall ∨ ¬i.trainNumberRegistered ∨ i.requiredData ≠ "" ∨ i.emergencyCall
  post := fun i o =>
    (o.currentCallTerminated ↔ i.currentCall) ∧
    (o.trainNumberDeregistered ↔ i.trainNumberRegistered) ∧
    (o.requiredDataStored ↔ i.requiredData ≠ "") ∧
    (o.emergencyCallConfirmed ↔ i.emergencyCall) ∧
    (o.currentCallTerminated → i.currentCall) ∧
    (o.trainNumberDeregistered → i.trainNumberRegistered) ∧
    (o.requiredDataStored → i.requiredData ≠ "") ∧
    (o.emergencyCallConfirmed → i.emergencyCall)

example : Spec.pre { currentCall := true, trainNumberRegistered := false, requiredData := "data", emergencyCall := true } ∧ Spec.post { currentCall := true, trainNumberRegistered := false, requiredData := "data", emergencyCall := true } { currentCallTerminated := true, trainNumberDeregistered := false, requiredDataStored := true, emergencyCallConfirmed := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { currentCallTerminated := decide (x.currentCall),
    trainNumberDeregistered := decide (x.trainNumberRegistered),
    requiredDataStored := decide (x.requiredData ≠ ""),
    emergencyCallConfirmed := decide (x.emergencyCall) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
