import ContractForge
open ContractForge

-- 11.3.8/S1: The network operator shall implement the required functionality to validate the information exchanged between the mobile and network on registration and deregistration.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mobileNumber : String
  networkNumber : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNumber ≠ "" ∧ i.networkNumber ≠ ""
  post := fun i o => (o.valid = true ↔ i.mobileNumber = i.networkNumber) ∧
                     (o.valid = false → o.message = "Numbers do not match")

example : Spec.pre { mobileNumber := "1234567890", networkNumber := "1234567890" } ∧
          Spec.post { mobileNumber := "1234567890", networkNumber := "1234567890" }
                    { valid := true, message := "" } := by
  unfold Spec; decide
