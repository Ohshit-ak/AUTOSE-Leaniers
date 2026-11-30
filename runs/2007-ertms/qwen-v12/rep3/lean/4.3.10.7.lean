import ContractForge
open ContractForge

-- 4.3.10.7: The following information shall be recorded: any transition of Level and of operational status the driver's confirmation of transition to shunting train supervision data and information received from national train control systems actual speed full service brake intervention emergency brake intervention applying the train trip function selection of the override control override of the route suitability function isolation of on board ETCS equipmen data entered, recieved or indicated to the driver
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  level : Nat
  operationalStatus : Nat
  driverConfirmation : Bool
  shuntingData : Option Nat
  nationalTrainControlData : Option Nat
  actualSpeed : Nat
  fullServiceBrakeIntervention : Bool
  emergencyBrakeIntervention : Bool
  trainTripFunctionSelection : Nat
  overrideControl : Nat
  routeSuitabilityFunctionIsolation : Bool
  onBoardETCSEquipmentData : Option Nat
  dataEntered : Option Nat
  dataRecieved : Option Nat
  dataIndicated : Option Nat
  deriving DecidableEq, Repr

structure Output where
  level : Nat
  operationalStatus : Nat
  driverConfirmation : Bool
  shuntingData : Option Nat
  nationalTrainControlData : Option Nat
  actualSpeed : Nat
  fullServiceBrakeIntervention : Bool
  emergencyBrakeIntervention : Bool
  trainTripFunctionSelection : Nat
  overrideControl : Nat
  routeSuitabilityFunctionIsolation : Bool
  onBoardETCSEquipmentData : Option Nat
  dataEntered : Option Nat
  dataRecieved : Option Nat
  dataIndicated : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => (o.level = i.level) ∧
                     (o.operationalStatus = i.operationalStatus) ∧
                     (o.driverConfirmation = i.driverConfirmation) ∧
                     (o.shuntingData = i.shuntingData) ∧
                     (o.nationalTrainControlData = i.nationalTrainControlData) ∧
                     (o.actualSpeed = i.actualSpeed) ∧
                     (o.fullServiceBrakeIntervention = i.fullServiceBrakeIntervention) ∧
                     (o.emergencyBrakeIntervention = i.emergencyBrakeIntervention) ∧
                     (o.trainTripFunctionSelection = i.trainTripFunctionSelection) ∧
                     (o.overrideControl = i.overrideControl) ∧
                     (o.routeSuitabilityFunctionIsolation = i.routeSuitabilityFunctionIsolation) ∧
                     (o.onBoardETCSEquipmentData = i.onBoardETCSEquipmentData) ∧
                     (o.dataEntered = i.dataEntered) ∧
                     (o.dataRecieved = i.dataRecieved) ∧
                     (o.dataIndicated = i.dataIndicated)

example : Spec.pre { level := 1, operationalStatus := 2, driverConfirmation := true, shuntingData := some 0, nationalTrainControlData := some 1, actualSpeed := 50, fullServiceBrakeIntervention := false, emergencyBrakeIntervention := false, trainTripFunctionSelection := 1, overrideControl := 0, routeSuitabilityFunctionIsolation := false, onBoardETCSEquipmentData := some 1, dataEntered := some 1, dataRecieved := some 1, dataIndicated := some 1 } ∧
          Spec.post { level := 1, operationalStatus := 2, driverConfirmation := true, shuntingData := some 0, nationalTrainControlData := some 1, actualSpeed := 50, fullServiceBrakeIntervention := false, emergencyBrakeIntervention := false, trainTripFunctionSelection := 1, overrideControl := 0, routeSuitabilityFunctionIsolation := false, onBoardETCSEquipmentData := some 1, dataEntered := some 1, dataRecieved := some 1, dataIndicated := some 1 }
                    { level := 1, operationalStatus := 2, driverConfirmation := true, shuntingData := some 0, nationalTrainControlData := some 1, actualSpeed := 50, fullServiceBrakeIntervention := false, emergencyBrakeIntervention := false, trainTripFunctionSelection := 1, overrideControl := 0, routeSuitabilityFunctionIsolation := false, onBoardETCSEquipmentData := some 1, dataEntered := some 1, dataRecieved := some 1, dataIndicated := some 1 } := by
  unfold Spec; decide
