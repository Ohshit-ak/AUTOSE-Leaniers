import ContractForge
open ContractForge

-- 3.1.4.1.1/S1: The THEMAS system shall determine wh en a reported temperature or a changed temperature setting exceeds the limits set by the overtemperature values.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  reportedTemp : Nat
  overtempValues : List Nat
  deriving DecidableEq, Repr

structure Output where
  exceeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.reportedTemp ≠ 0 ∧ i.overtempValues.Nodup
  post := fun i o => o.exceeded = true ↔ ∃ v ∈ i.overtempValues, i.reportedTemp ≥ v

example : Spec.pre { reportedTemp := 85, overtempValues := [80, 90] } ∧
          Spec.post { reportedTemp := 85, overtempValues := [80, 90] }
                    { exceeded := true } := by
  unfold Spec; decide
