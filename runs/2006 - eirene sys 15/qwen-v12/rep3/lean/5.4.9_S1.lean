import ContractForge
open ContractForge

-- 5.4.9/S1: Upon detection (automatically or based on a list stored in the Cab radio) of the additional on-train functions for equipment physically connected to the Cab radio, a USSD message (see section 11) shall be sent by the Cab radio after activation of the registration or deregistration function.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  registeredFunctions : List String
  additionalFunctions : List String
  deriving DecidableEq, Repr

structure Output where
  sentUSSD : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registeredFunctions ≠ [] ∨ i.additionalFunctions ≠ []
  post := fun i o => o.sentUSSD = true ↔
    (i.additionalFunctions ≠ [] ∧
     (∃ f ∈ i.additionalFunctions, f ∉ i.registeredFunctions))

example : Spec.pre { registeredFunctions := ["func1"], additionalFunctions := ["func2", "func3"] } ∧
          Spec.post { registeredFunctions := ["func1"], additionalFunctions := ["func2", "func3"] }
                    { sentUSSD := true } := by
  unfold Spec; decide
