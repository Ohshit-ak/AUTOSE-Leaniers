import ContractForge
open ContractForge

-- 4.5.36/S1: Specific environmental test procedures to be followed for EIRENE mobile equipment shall include the following tests as defined in the [IEC 68] series: (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  temperature : Nat
  humidity    : Nat
  deriving DecidableEq, Repr

structure Output where
  passed     : Bool
  temperatureTestPassed : Bool
  humidityTestPassed    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 ≤ i.temperature ∧ i.temperature ≤ 100 ∧ 0 ≤ i.humidity ∧ i.humidity ≤ 100
  post := fun i o => (o.passed = true ↔
    o.temperatureTestPassed = true ∧ o.humidityTestPassed = true) ∧
    o.temperatureTestPassed = true ↔
    (i.temperature ≤ 50 ∨ (50 < i.temperature ∧ i.temperature ≤ 70)) ∧
    o.humidityTestPassed = true ↔
    (i.humidity ≤ 50 ∨ (50 < i.humidity ∧ i.humidity ≤ 70))

example : Spec.pre { temperature := 60, humidity := 60 } ∧
          Spec.post { temperature := 60, humidity := 60 }
                    { passed := true, temperatureTestPassed := true, humidityTestPassed := true } := by
  unfold Spec; decide
