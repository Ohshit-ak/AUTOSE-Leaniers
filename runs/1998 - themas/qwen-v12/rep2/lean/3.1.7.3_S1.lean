import ContractForge
open ContractForge

-- 3.1.7.3/S1: When the THEMAS system detects a request for an alarm, this process shall detect which of the two alarms are being requested.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  alarmType : String
  deriving DecidableEq, Repr

structure Output where
  alarmDetected : Bool
  alarmTypeDetected : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.alarmType ≠ ""
  post := fun i o => (o.alarmDetected = true ↔ i.alarmType = "fire" ∨ i.alarmType = "smoke") ∧
                     (o.alarmDetected = true → o.alarmTypeDetected = i.alarmType)

example : Spec.pre { alarmType := "fire" } ∧
          Spec.post { alarmType := "fire" }
                    { alarmDetected := true, alarmTypeDetected := "fire" } := by
  unfold Spec; decide
