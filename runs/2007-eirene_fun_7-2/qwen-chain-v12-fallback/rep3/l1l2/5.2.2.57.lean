import ContractForge
open ContractForge

-- 5.2.2.57: 5.2.2.57 If a train-borne recorder is connected to the Cab radio, details of an incoming Railway emergency call shall be transmitted to the train-borne recorder for recording, see section 5.8. (M) Confirm receipt of Railway emergency call

-- L0 spec

structure Input where
  isRecorderConnected : Bool
  deriving DecidableEq, Repr

structure Output where
  emergencyCallReceived : Bool
  emergencyCallDetails : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isRecorderConnected
  post := fun i o => (o.emergencyCallReceived = true ↔ i.isRecorderConnected) ∧
                     (o.emergencyCallReceived = true → o.emergencyCallDetails ≠ none) ∧
                     (o.emergencyCallReceived = false → o.emergencyCallDetails = none)

example : Spec.pre { isRecorderConnected := true } ∧
          Spec.post { isRecorderConnected := true }
                     { emergencyCallReceived := true, emergencyCallDetails := some "Emergency call details" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { emergencyCallReceived := decide (x.isRecorderConnected),
    emergencyCallDetails := if x.isRecorderConnected then some "Emergency call details" else none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
