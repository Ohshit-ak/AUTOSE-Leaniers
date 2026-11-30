import ContractForge
open ContractForge

-- 3.1.3.3/S1: Two types of temperature data shall be recognized from the thermostats: 1) the temperature setting and 2) the current temperature.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  temperatureSetting : Nat
  currentTemperature : Nat
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  currentTemperature : Nat
  temperatureSetting : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.processed = true ∧
                     (o.currentTemperature = i.currentTemperature ∧
                      o.temperatureSetting = i.temperatureSetting)

example : Spec.pre { temperatureSetting := 22, currentTemperature := 20 } ∧
          Spec.post { temperatureSetting := 22, currentTemperature := 20 }
                    { processed := true, currentTemperature := 20, temperatureSetting := 22 } := by
  unfold Spec; decide
