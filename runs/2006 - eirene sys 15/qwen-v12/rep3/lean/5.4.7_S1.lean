import ContractForge
open ContractForge

-- 5.4.7/S1: Upon activation of the registration function, a USSD message (see section 11) shall be sent by the Cab radio.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  activated : Bool
  deriving DecidableEq, Repr

structure Output where
  sentUSSD : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.activated = true
  post := fun i o => o.sentUSSD = true

example : Spec.pre { activated := true } ∧
          Spec.post { activated := true } { sentUSSD := true } := by
  unfold Spec; decide
