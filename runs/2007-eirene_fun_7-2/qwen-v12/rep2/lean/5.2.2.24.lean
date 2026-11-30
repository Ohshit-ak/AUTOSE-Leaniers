import ContractForge
open ContractForge

-- 5.2.2.24: 5.2.2.24 Once the call is terminated, the continuous visual alarm indication in the cab shall cease. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure CallRecord where
  terminated : Bool
  alarmActive : Bool
  deriving DecidableEq, Repr

structure Input where
  call : CallRecord
  deriving DecidableEq, Repr

structure Output where
  call : CallRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.call.terminated = true
  post := fun i o => o.call.terminated = i.call.terminated ∧
                     o.call.alarmActive = false

example : Spec.pre { call := { terminated := true, alarmActive := true } } ∧
          Spec.post { call := { terminated := true, alarmActive := true } }
                     { call := { terminated := true, alarmActive := false } } := by
  unfold Spec; decide
