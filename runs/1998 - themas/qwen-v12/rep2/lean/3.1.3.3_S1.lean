import ContractForge
open ContractForge

-- 3.1.3.3/S1: Two types of temperature data shall be recognized from the thermostats: 1) the temperature setting and 2) the current temperature.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  temperatureSetting : Nat
  currentTemperature : Nat
  deriving DecidableEq, Repr

structure Output where
  validated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.validated = true ↔
    (i.temperatureSetting ≤ 100) ∧
    (i.currentTemperature ≤ 100)

example : Spec.pre { temperatureSetting := 25, currentTemperature := 20 } ∧
          Spec.post { temperatureSetting := 25, currentTemperature := 20 }
                    { validated := true } := by
  unfold Spec; decide
