import ContractForge
open ContractForge

-- 5.4.7/S1: Upon activation of the registration function, a USSD message (see section 11) shall be sent by the Cab radio.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  registered : Bool
  deriving DecidableEq, Repr

structure Output where
  sentUssd : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registered = true
  post := fun i o => o.sentUssd = true

example : Spec.pre { registered := true } ∧ Spec.post { registered := true } { sentUssd := true } := by
  unfold Spec; decide
