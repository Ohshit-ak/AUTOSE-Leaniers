import ContractForge
open ContractForge

-- 3.1.3.3/S4: If the current temperature value is strictly less than the lower value of the valid temperature range or if the received temperature value is strictly greater than the upper value of the valid temperature range, then the THEMAS system shall identify the current temperature value as an invalid temperature and shall output an invalid temperature status.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  currentTemp : Nat
  lowerBound  : Nat
  upperBound  : Nat
  deriving DecidableEq, Repr

structure Output where
  validTemp  : Bool
  status     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.validTemp = false ∧ o.status = "Invalid temperature") ↔
                     (i.currentTemp < i.lowerBound ∨ i.currentTemp > i.upperBound)

example : Spec.pre { currentTemp := 10, lowerBound := 15, upperBound := 25 } ∧
          Spec.post { currentTemp := 10, lowerBound := 15, upperBound := 25 }
                    { validTemp := false, status := "Invalid temperature" } := by
  unfold Spec; decide
