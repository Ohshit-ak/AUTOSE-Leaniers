import ContractForge
open ContractForge

-- 3.1.5.1.3/S3: When a request to turn on a heating or cooling unit is received, the system shall determine if the request can be honored.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { canHonorRequest := decide (x.isHeating → x.temperatureSetpoint < x.currentTemperature) ∧
                        (¬x.isHeating → x.temperatureSetpoint > x.currentTemperature),
    newTemperatureSetpoint := x.temperatureSetpoint }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
