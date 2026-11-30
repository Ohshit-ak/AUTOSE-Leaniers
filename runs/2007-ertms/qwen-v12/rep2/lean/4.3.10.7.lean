import ContractForge
open ContractForge

-- 4.3.10.7: The following information shall be recorded: any transition of Level and of operational status the driver's confirmation of transition to shunting train supervision data and information received from national train control systems actual speed full service brake intervention emergency brake intervention applying the train trip function selection of the override control override of the route suitability function isolation of on board ETCS equipmen data entered, recieved or indicated to the driver
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  level : Nat
  status : Nat
  shuntingConfirmed : Bool
  shuntingData : Bool
  nationalTrainControlData : Bool
  actualSpeed : Nat
  fullServiceBrake : Bool
  emergencyBrake : Bool
  tripFunction : Bool
  overrideControl : Bool
  routeSuitability : Bool
  isolation : Bool
  dataToDriver : String
  deriving DecidableEq, Repr

structure Output where
  recorded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.recorded = true ↔
    (i.level ≠ (i.level).pred ∧ i.status ≠ (i.status).pred) ∧
    i.shuntingConfirmed = true ∧
    i.shuntingData = true ∧
    i.nationalTrainControlData = true ∧
    i.actualSpeed ≠ 0 ∧
    i.fullServiceBrake = true ∧
    i.emergencyBrake = true ∧
    i.tripFunction = true ∧
    i.overrideControl = true ∧
    i.routeSuitability = true ∧
    i.isolation = true ∧
    i.dataToDriver ≠ ""

example : Spec.pre { level := 0, status := 0, shuntingConfirmed := false, shuntingData := false, nationalTrainControlData := false, actualSpeed := 0, fullServiceBrake := false, emergencyBrake := false, tripFunction := false, overrideControl := false, routeSuitability := false, isolation := false, dataToDriver := "test" } ∧ Spec.post { level := 0, status := 0, shuntingConfirmed := false, shuntingData := false, nationalTrainControlData := false, actualSpeed := 0, fullServiceBrake := false, emergencyBrake := false, tripFunction := false, overrideControl := false, routeSuitability := false, isolation := false, dataToDriver := "test" } { recorded := false } := by
  unfold Spec; decide
