import ContractForge
open ContractForge

-- 4.3.10.7: The following information shall be recorded: any transition of Level and of operational status the driver's confirmation of transition to shunting train supervision data and information received from national train control systems actual speed full service brake intervention emergency brake intervention applying the train trip function selection of the override control override of the route suitability function isolation of on board ETCS equipmen data entered, recieved or indicated to the driver
-- compiles: True · rejects_bad_example: False · checked: False

structure Input where
  level : Nat
  operationalStatus : String
  shuntingConfirmation : Bool
  shuntingData : Bool
  nationalTrainControlData : Bool
  actualSpeed : Nat
  fullServiceBrake : Bool
  emergencyBrake : Bool
  trainTripFunction : Bool
  overrideControl : Bool
  routeSuitabilityFunction : Bool
  isolationOfETCS : Bool
  dataEntered : String
  dataReceived : String
  dataIndicated : String
  deriving DecidableEq, Repr

structure Output where
  level : Nat
  operationalStatus : String
  shuntingConfirmation : Bool
  shuntingData : Bool
  nationalTrainControlData : Bool
  actualSpeed : Nat
  fullServiceBrake : Bool
  emergencyBrake : Bool
  trainTripFunction : Bool
  overrideControl : Bool
  routeSuitabilityFunction : Bool
  isolationOfETCS : Bool
  dataEntered : String
  dataReceived : String
  dataIndicated : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => (o.level = i.level) ∧
                     (o.operationalStatus = i.operationalStatus) ∧
                     (o.shuntingConfirmation = i.shuntingConfirmation) ∧
                     (o.shuntingData = i.shuntingData) ∧
                     (o.nationalTrainControlData = i.nationalTrainControlData) ∧
                     (o.actualSpeed = i.actualSpeed) ∧
                     (o.fullServiceBrake = i.fullServiceBrake) ∧
                     (o.emergencyBrake = i.emergencyBrake) ∧
                     (o.trainTripFunction = i.trainTripFunction) ∧
                     (o.overrideControl = i.overrideControl) ∧
                     (o.routeSuitabilityFunction = i.routeSuitabilityFunction) ∧
                     (o.isolationOfETCS = i.isolationOfETCS) ∧
                     (o.dataEntered = i.dataEntered) ∧
                     (o.dataReceived = i.dataReceived) ∧
                     (o.dataIndicated = i.dataIndicated)

example : Spec.pre { level := 1, operationalStatus := "normal", shuntingConfirmation := false,
                     shuntingData := false, nationalTrainControlData := false,
                     actualSpeed := 50, fullServiceBrake := false, emergencyBrake := false,
                     trainTripFunction := false, overrideControl := false,
                     routeSuitabilityFunction := false, isolationOfETCS := false,
                     dataEntered := "data1", dataReceived := "data2", dataIndicated := "data3" } ∧
          Spec.post { level := 1, operationalStatus := "normal", shuntingConfirmation := false,
                      shuntingData := false, nationalTrainControlData := false,
                      actualSpeed := 50, fullServiceBrake := false, emergencyBrake := false,
                      trainTripFunction := false, overrideControl := false,
                      routeSuitabilityFunction := false, isolationOfETCS := false,
                      dataEntered := "data1", dataReceived := "data2", dataIndicated := "data3" }
                    { level := 1, operationalStatus := "normal", shuntingConfirmation := false,
                      shuntingData := false, nationalTrainControlData := false,
                      actualSpeed := 50, fullServiceBrake := false, emergencyBrake := false,
                      trainTripFunction := false, overrideControl := false,
                      routeSuitabilityFunction := false, isolationOfETCS := false,
                      dataEntered := "data1", dataReceived := "data2", dataIndicated := "data3" } := by
  unfold Spec; decide
