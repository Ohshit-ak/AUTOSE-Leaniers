import ContractForge
open ContractForge

-- 2.3.4: 2.3.4 If the text message facility is implemented, it shall not interfere with the ability of users to make or receive high priority voice or data calls. (M) General data applications
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  isTextMessageEnabled : Bool
  isHighPriorityCall : Bool
  deriving DecidableEq, Repr

structure Output where
  canMakeCall : Bool
  canReceiveCall : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isTextMessageEnabled = true
  post := fun i o => (o.canMakeCall = true ↔ i.isHighPriorityCall = false) ∧
                     (o.canReceiveCall = true ↔ i.isHighPriorityCall = false)

example : Spec.pre { isTextMessageEnabled := true, isHighPriorityCall := false } ∧
          Spec.post { isTextMessageEnabled := true, isHighPriorityCall := false }
                    { canMakeCall := true, canReceiveCall := true } := by
  unfold Spec; decide
