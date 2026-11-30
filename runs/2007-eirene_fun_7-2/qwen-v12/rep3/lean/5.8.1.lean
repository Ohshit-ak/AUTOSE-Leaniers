import ContractForge
open ContractForge

-- 5.8.1: 5.8.1 The Cab radio shall be able to provide the following information to a train-borne recorder or other equipment via a standardised interface: activation of Cab radio emergency call button; (M) receipt of incoming Railway emergency call; (M) termination of outgoing or incoming Railway emergency call; (M) radio faults; (O) driver safety device alarm message transmission; (M) details of confirmation of Railway emergency call. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  emergencyCallActivated : Bool
  incomingEmergencyCallReceived : Bool
  outgoingEmergencyCallTerminated : Bool
  radioFaults : Bool
  driverSafetyDeviceAlarmMessage : Option String
  emergencyCallConfirmed : Bool
  deriving DecidableEq, Repr

structure Output where
  emergencyCallActivated : Bool
  incomingEmergencyCallReceived : Bool
  outgoingEmergencyCallTerminated : Bool
  radioFaults : Bool
  driverSafetyDeviceAlarmMessage : Option String
  emergencyCallConfirmed : Bool
  deriving DecidableEq, Repr

-- IMPL: Standardised interface for Cab radio to train-borne recorder

def Spec : Contract Input Output where
  pre  := fun i => i.emergencyCallActivated ∨
                   i.incomingEmergencyCallReceived ∨
                   i.outgoingEmergencyCallTerminated ∨
                   i.radioFaults ∨
                   i.driverSafetyDeviceAlarmMessage.isSome ∨
                   i.emergencyCallConfirmed
  post := fun i o => (o.emergencyCallActivated = i.emergencyCallActivated) ∧
                     (o.incomingEmergencyCallReceived = i.incomingEmergencyCallReceived) ∧
                     (o.outgoingEmergencyCallTerminated = i.outgoingEmergencyCallTerminated) ∧
                     (o.radioFaults = i.radioFaults) ∧
                     (o.driverSafetyDeviceAlarmMessage = i.driverSafetyDeviceAlarmMessage) ∧
                     (o.emergencyCallConfirmed = i.emergencyCallConfirmed)

example : Spec.pre { emergencyCallActivated := true,
                     incomingEmergencyCallReceived := false,
                     outgoingEmergencyCallTerminated := false,
                     radioFaults := false,
                     driverSafetyDeviceAlarmMessage := none,
                     emergencyCallConfirmed := false } ∧
          Spec.post { emergencyCallActivated := true,
                      incomingEmergencyCallReceived := false,
                      outgoingEmergencyCallTerminated := false,
                      radioFaults := false,
                      driverSafetyDeviceAlarmMessage := none,
                      emergencyCallConfirmed := false }
                    { emergencyCallActivated := true,
                      incomingEmergencyCallReceived := false,
                      outgoingEmergencyCallTerminated := false,
                      radioFaults := false,
                      driverSafetyDeviceAlarmMessage := none,
                      emergencyCallConfirmed := false } := by
  unfold Spec; decide
