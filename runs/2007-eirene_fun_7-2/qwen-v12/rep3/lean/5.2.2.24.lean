import ContractForge
open ContractForge

-- 5.2.2.24: 5.2.2.24 Once the call is terminated, the continuous visual alarm indication in the cab shall cease. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callTerminated : Bool
  alarmActive     : Bool
  deriving DecidableEq, Repr

structure Output where
  alarmActive : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callTerminated
  post := fun i o => o.alarmActive = false

example : Spec.pre { callTerminated := true, alarmActive := true } ∧
          Spec.post { callTerminated := true, alarmActive := true }
                    { alarmActive := false } := by
  unfold Spec; decide
