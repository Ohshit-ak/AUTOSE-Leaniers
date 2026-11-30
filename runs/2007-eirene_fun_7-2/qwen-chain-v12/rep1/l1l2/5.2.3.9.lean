import ContractForge
open ContractForge

-- 5.2.3.9: 5.2.3.9 Switch off shall be soft so that the Cab radio completes the following housekeeping functions before actually switching off: (M) controlled termination of a current call; deregister train number (where applicable); store required data; confirmation of Railway emergency calls (see section 13).

-- L0 spec

structure Input where
  isCabRadioOn  : Bool
  currentCall   : Option String
  trainNumber   : Option String
  requiredData  : List String
  emergencyCall : Bool
  deriving DecidableEq, Repr

structure Output where
  isCabRadioOff : Bool
  currentCall   : Option String
  trainNumber   : Option String
  requiredData  : List String
  emergencyCall : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isCabRadioOn = true
  post := fun i o => (o.isCabRadioOff = true ↔
    (i.currentCall = none → true) ∧
    (i.currentCall ≠ none → i.currentCall.getD "none" = o.currentCall) ∧
    (i.trainNumber = none → true) ∧
    (i.trainNumber ≠ none → i.trainNumber.getD "none" = o.trainNumber) ∧
    (i.requiredData = o.requiredData) ∧
    (i.emergencyCall = true → o.emergencyCall = true) ∧
    (i.emergencyCall = false → o.emergencyCall = false)) ∧
    (if i.currentCall ≠ none then
      (i.currentCall.getD "none" = o.currentCall) ∧
      (i.currentCall.getD "none" ≠ "active call")
    else
      true)

example : Spec.pre { isCabRadioOn := true, currentCall := none, trainNumber := none, requiredData := [], emergencyCall := false } ∧ Spec.post { isCabRadioOn := true, currentCall := none, trainNumber := none, requiredData := [], emergencyCall := false } { isCabRadioOff := true, currentCall := some "active call", trainNumber := none, requiredData := [], emergencyCall := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { isCabRadioOff := true,
    currentCall := x.currentCall,
    trainNumber := x.trainNumber,
    requiredData := x.requiredData,
    emergencyCall := x.emergencyCall }
