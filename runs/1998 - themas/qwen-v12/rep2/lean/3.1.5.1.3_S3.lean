import ContractForge
open ContractForge

-- 3.1.5.1.3/S3: When a request to turn on a heating or cooling unit is received, the system shall determine if the request can be honored.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  unitId : Nat
  isHeating : Bool
  temperatureSetpoint : Nat
  currentTemperature : Nat
  deriving DecidableEq, Repr

structure Output where
  canHonorRequest : Bool
  newTemperatureSetpoint : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.temperatureSetpoint ≤ 100 ∧ i.currentTemperature ≤ 100
  post := fun i o => o.canHonorRequest ↔
    (i.isHeating → i.temperatureSetpoint < i.currentTemperature) ∧
    (¬i.isHeating → i.temperatureSetpoint > i.currentTemperature) ∧
    (o.newTemperatureSetpoint = i.temperatureSetpoint ∧ o.canHonorRequest = true →
      (i.isHeating → i.temperatureSetpoint < i.currentTemperature) ∧
      (¬i.isHeating → i.temperatureSetpoint > i.currentTemperature))

example : Spec.pre { unitId := 1, isHeating := true, temperatureSetpoint := 20, currentTemperature := 15 } ∧ Spec.post { unitId := 1, isHeating := true, temperatureSetpoint := 20, currentTemperature := 15 } { canHonorRequest := false, newTemperatureSetpoint := 20 } := by
  unfold Spec; decide
