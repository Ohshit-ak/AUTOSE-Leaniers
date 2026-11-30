import ContractForge
open ContractForge

-- 3.1.4.1.3/S1: The THEMAS system shall compare the reported temperature value to the temperature setting and detect when the temperature value exceeds the specified limits.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  reportedTemp : Nat
  tempSetting  : Nat
  upperLimit   : Nat
  lowerLimit   : Nat
  deriving DecidableEq, Repr

structure Output where
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.reportedTemp ≤ 1000 ∧ i.tempSetting ≤ 1000 ∧ i.upperLimit ≤ 1000 ∧ i.lowerLimit ≤ 1000
  post := fun i o => o.status = "within limits" ↔ i.lowerLimit ≤ i.reportedTemp ∧ i.reportedTemp ≤ i.upperLimit ∧
                      o.status = "exceeded upper limit" ↔ i.reportedTemp > i.upperLimit ∧
                      o.status = "exceeded lower limit" ↔ i.reportedTemp < i.lowerLimit

example : Spec.pre { reportedTemp := 75, tempSetting := 70, upperLimit := 80, lowerLimit := 60 } ∧
          Spec.post { reportedTemp := 75, tempSetting := 70, upperLimit := 80, lowerLimit := 60 }
                    { status := "within limits" } := by
  unfold Spec; decide
