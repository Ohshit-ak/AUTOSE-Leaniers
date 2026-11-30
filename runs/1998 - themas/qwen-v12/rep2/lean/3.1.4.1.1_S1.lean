import ContractForge
open ContractForge

-- 3.1.4.1.1/S1: The THEMAS system shall determine wh en a reported temperature or a changed temperature setting exceeds the limits set by the overtemperature values.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  temperature : Nat
  overtemperatureValues : Nat
  deriving DecidableEq, Repr

structure Output where
  exceeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.temperature ≥ 50 ∧ i.overtemperatureValues ≥ 50
  post := fun i o => o.exceeded = true ↔ i.temperature > i.overtemperatureValues

example : Spec.pre { temperature := 100, overtemperatureValues := 90 } ∧
          Spec.post { temperature := 100, overtemperatureValues := 90 }
                    { exceeded := true } := by
  unfold Spec; decide
