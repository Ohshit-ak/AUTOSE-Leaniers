import ContractForge
open ContractForge

-- 3.1.7.3/S1: When the THEMAS system detects a request for an alarm, this process shall detect which of the two alarms are being requested.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  request : String
  deriving DecidableEq, Repr

structure Output where
  alarmRequested : Bool
  alarmType : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.request ≠ ""
  post := fun i o => (o.alarmRequested = true ↔
    (i.request = "alarm1" ∨ i.request = "alarm2")) ∧
    (o.alarmType = "alarm1" ↔ i.request = "alarm1") ∧
    (o.alarmType = "alarm2" ↔ i.request = "alarm2")

example : Spec.pre { request := "alarm1" } ∧
          Spec.post { request := "alarm1" }
                     { alarmRequested := true, alarmType := "alarm1" } := by
  unfold Spec; decide
