import ContractForge
open ContractForge

-- 3.1.4.1.3/S1: The THEMAS system shall compare the reported temperature value to the temperature setting and detect when the temperature value exceeds the specified limits.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  reportedTemp : Nat
  tempSetting  : Nat
  tempLimit    : Nat
  deriving DecidableEq, Repr

structure Output where
  exceedsLimit : Bool
  status       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.reportedTemp ≠ 0 ∧ i.tempSetting ≠ 0 ∧ i.tempLimit ≠ 0
  post := fun i o => (o.exceedsLimit = true ↔ i.reportedTemp > i.tempLimit) ∧
                     (o.status = "Within Limits" ↔ o.exceedsLimit = false)

example : Spec.pre { reportedTemp := 35, tempSetting := 30, tempLimit := 40 } ∧ Spec.post { reportedTemp := 35, tempSetting := 30, tempLimit := 40 } { exceedsLimit := false, status := "Within Limits" } := by
  unfold Spec; decide
