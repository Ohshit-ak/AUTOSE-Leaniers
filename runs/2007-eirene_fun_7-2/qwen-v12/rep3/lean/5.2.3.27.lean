import ContractForge
open ContractForge

-- 5.2.3.27: 5.2.3.27 Where the driver is required to enter the train number information, the information entered shall be shown on the display and require confirmation by the driver before further actions are possible. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  trainNumber : String
  deriving DecidableEq, Repr

structure Output where
  trainNumber : String
  confirmed   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ ""
  post := fun i o => o.trainNumber = i.trainNumber ∧
                     (o.confirmed = true ↔ o.trainNumber ≠ "")

example : Spec.pre { trainNumber := "12345" } ∧
          Spec.post { trainNumber := "12345" }
                    { trainNumber := "12345", confirmed := true } := by
  unfold Spec; decide
