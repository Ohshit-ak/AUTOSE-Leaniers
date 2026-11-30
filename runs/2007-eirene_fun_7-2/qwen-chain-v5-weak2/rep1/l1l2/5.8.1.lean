import ContractForge
open ContractForge

-- 5.8.1: 5.8.1 The Cab radio shall be able to provide the following information to a train-borne recorder or other equipment via a standardised interface: activation of Cab radio emergency call button; (M) receipt of incoming Railway emergency call; (M) termination of outgoing or incoming Railway emergency call; (M) radio faults; (O) driver safety device alarm message transmission; (M) details of confirmation of Railway emergency call. (M)

-- L0 spec

structure Input where
  emergencyCallActivation : Bool
  incomingEmergencyCall   : Bool
  outgoingEmergencyCall   : Bool
  radioFaults             : Bool
  driverSafetyDeviceAlarm : Bool
  confirmationDetails    : Bool
  deriving DecidableEq, Repr

structure Output where
  emergencyCallActivation : Bool
  incomingEmergencyCall   : Bool
  outgoingEmergencyCall   : Bool
  radioFaults             : Bool
  driverSafetyDeviceAlarm : Bool
  confirmationDetails    : Bool
  deriving DecidableEq, Repr

-- IMPL: Standardised interface for Cab radio to train-borne recorder

def Spec : Contract Input Output where
  pre  := fun i => i.emergencyCallActivation ∨ i.incomingEmergencyCall ∨
                   i.outgoingEmergencyCall ∨ i.radioFaults ∨
                   i.driverSafetyDeviceAlarm ∨ i.confirmationDetails
  post := fun i o => (o.emergencyCallActivation = i.emergencyCallActivation) ∧
                     (o.incomingEmergencyCall = i.incomingEmergencyCall) ∧
                     (o.outgoingEmergencyCall = i.outgoingEmergencyCall) ∧
                     (o.radioFaults = i.radioFaults) ∧
                     (o.driverSafetyDeviceAlarm = i.driverSafetyDeviceAlarm) ∧
                     (o.confirmationDetails = true →
                       (i.emergencyCallActivation ∨ i.incomingEmergencyCall ∨
                        i.outgoingEmergencyCall ∨ i.radioFaults ∨
                        i.driverSafetyDeviceAlarm)) ∧
                     (o.confirmationDetails = false →
                       (o.emergencyCallActivation = false) ∧
                       (o.incomingEmergencyCall = false) ∧
                       (o.outgoingEmergencyCall = false) ∧
                       (o.radioFaults = false) ∧
                       (o.driverSafetyDeviceAlarm = false))

example : Spec.pre { emergencyCallActivation := true, incomingEmergencyCall := false, outgoingEmergencyCall := false, radioFaults := false, driverSafetyDeviceAlarm := false, confirmationDetails := true } ∧
          Spec.post { emergencyCallActivation := true, incomingEmergencyCall := false, outgoingEmergencyCall := false, radioFaults := false, driverSafetyDeviceAlarm := false, confirmationDetails := true } { emergencyCallActivation := true, incomingEmergencyCall := false, outgoingEmergencyCall := false, radioFaults := false, driverSafetyDeviceAlarm := false, confirmationDetails := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  confirmationDetails : Bool
  emergencyCallActivation : Bool
  incomingEmergencyCall : Bool
  outgoingEmergencyCall : Bool
  radioFaults : Bool
  driverSafetyDeviceAlarm : Bool
  deriving DecidableEq, Repr

def ComputeConfirmationDetailsContract : Contract Input Mid where
  pre  := fun i => i.emergencyCallActivation ∨ i.incomingEmergencyCall ∨
                   i.outgoingEmergencyCall ∨ i.radioFaults ∨
                   i.driverSafetyDeviceAlarm ∨ i.confirmationDetails
  post := fun i m => ((m.confirmationDetails = true →
                       (i.emergencyCallActivation ∨ i.incomingEmergencyCall ∨
                        i.outgoingEmergencyCall ∨ i.radioFaults ∨
                        i.driverSafetyDeviceAlarm)) ∧
                     (m.confirmationDetails = false →
                       (i.emergencyCallActivation = false) ∧
                       (i.incomingEmergencyCall = false) ∧
                       (i.outgoingEmergencyCall = false) ∧
                       (i.radioFaults = false) ∧
                       (i.driverSafetyDeviceAlarm = false))) ∧ m.emergencyCallActivation = i.emergencyCallActivation ∧ m.incomingEmergencyCall = i.incomingEmergencyCall ∧ m.outgoingEmergencyCall = i.outgoingEmergencyCall ∧ m.radioFaults = i.radioFaults ∧ m.driverSafetyDeviceAlarm = i.driverSafetyDeviceAlarm

def ApplyConfirmationDetailsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.emergencyCallActivation = m.confirmationDetails → m.emergencyCallActivation) ∧
                     (o.incomingEmergencyCall = m.confirmationDetails → m.incomingEmergencyCall) ∧
                     (o.outgoingEmergencyCall = m.confirmationDetails → m.outgoingEmergencyCall) ∧
                     (o.radioFaults = m.confirmationDetails → m.radioFaults) ∧
                     (o.driverSafetyDeviceAlarm = m.confirmationDetails → m.driverSafetyDeviceAlarm) ∧
                     (o.confirmationDetails = m.confirmationDetails)


