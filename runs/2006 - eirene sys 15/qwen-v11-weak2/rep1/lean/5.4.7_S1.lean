import ContractForge
open ContractForge

-- 5.4.7/S1: Upon activation of the registration function, a USSD message (see section 11) shall be sent by the Cab radio.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  registrationActivated : Bool
  ussdMessageSent       : Bool
  deriving DecidableEq, Repr

structure Output where
  registrationActivated : Bool
  ussdMessageSent       : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registrationActivated
  post := fun i o => o.registrationActivated = i.registrationActivated ∧
                     o.ussdMessageSent = true

example : Spec.pre { registrationActivated := true, ussdMessageSent := false } ∧
          Spec.post { registrationActivated := true, ussdMessageSent := false }
                    { registrationActivated := true, ussdMessageSent := true } := by
  unfold Spec; decide
