import ContractForge
open ContractForge

-- 5.7.4: 5.7.4 DSD alarm information shall be transmitted to the primary controller. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure DSDAlarm where
  info : String
  deriving DecidableEq, Repr

structure Input where
  alarms : List DSDAlarm
  deriving DecidableEq, Repr

structure Output where
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.alarms.length > 5
  post := fun i o => o.transmitted = true

example : Spec.pre { alarms := [{ info := "alarm1" }, { info := "alarm2" },
                                  { info := "alarm3" }, { info := "alarm4" },
                                  { info := "alarm5" }, { info := "alarm6" }] } ∧
          Spec.post { alarms := [{ info := "alarm1" }, { info := "alarm2" },
                                  { info := "alarm3" }, { info := "alarm4" },
                                  { info := "alarm5" }, { info := "alarm6" }] }
                    { transmitted := true } := by
  unfold Spec; decide
