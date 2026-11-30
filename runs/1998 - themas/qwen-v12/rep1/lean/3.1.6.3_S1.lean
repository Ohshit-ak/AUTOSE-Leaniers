import ContractForge
open ContractForge

-- 3.1.6.3/S1: This process shall recognize the values for the requested heating or cooling unit and the ON or OFF status that is being requested.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  unitId : Nat
  isHeating : Bool
  isOn : Bool
  deriving DecidableEq, Repr

structure Output where
  signal : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.unitId ≠ 0 ∧ i.isHeating = true ∨ i.isHeating = false ∧ i.isOn = true ∨ i.isOn = false
  post := fun i o => 
    (o.signal = "H" ↔ i.isHeating ∧ i.isOn) ∧
    (o.signal = "C" ↔ ¬i.isHeating ∧ i.isOn) ∧
    (o.signal = "O" ↔ i.isOn = false)

example : Spec.pre { unitId := 1, isHeating := true, isOn := true } ∧
          Spec.post { unitId := 1, isHeating := true, isOn := true }
                    { signal := "H" } := by
  unfold Spec; decide
