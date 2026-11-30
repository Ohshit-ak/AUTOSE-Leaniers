import ContractForge
open ContractForge

-- 5.4.9/S1: Upon detection (automatically or based on a list stored in the Cab radio) of the additional on-train functions for equipment physically connected to the Cab radio, a USSD message (see section 11) shall be sent by the Cab radio after activation of the registration or deregistration function.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functions : List String
  deregistration : Bool
  deriving DecidableEq, Repr

structure Output where
  messageSent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functions ≠ []
  post := fun i o => (o.messageSent = true ↔
    (i.deregistration = true → i.functions.contains "deregistration") ∧
    (i.deregistration = false → i.functions.contains "registration"))

example : Spec.pre { functions := ["registration", "deregistration"], deregistration := true } ∧
          Spec.post { functions := ["registration", "deregistration"], deregistration := true }
                    { messageSent := true } := by
  unfold Spec; decide
