import ContractForge
open ContractForge

-- 5.4.9/S1: Upon detection (automatically or based on a list stored in the Cab radio) of the additional on-train functions for equipment physically connected to the Cab radio, a USSD message (see section 11) shall be sent by the Cab radio after activation of the registration or deregistration function.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functions : List String
  registered : Bool
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registered = true ∨ i.functions.any (fun f => f = "USSD")
  post := fun i o => (o.sent = true ↔
    (i.registered = true ∧ i.functions.any (fun f => f = "USSD")) ∨
    (i.registered = false ∧ i.functions.any (fun f => f = "USSD" ∧ f ≠ "USSD")))

example : Spec.pre { functions := ["USSD", "GPS"], registered := true } ∧
          Spec.post { functions := ["USSD", "GPS"], registered := true }
                    { sent := true, message := "USSD message sent" } := by
  unfold Spec; decide
