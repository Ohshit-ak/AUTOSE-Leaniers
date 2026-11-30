import ContractForge
open ContractForge

-- 11.3.8/S1: The network operator shall implement the required functionality to validate the information exchanged between the mobile and network on registration and deregistration.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mobileNumber : String
  location    : String
  deriving DecidableEq, Repr

structure Output where
  valid     : Bool
  location  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNumber ≠ "" ∧ i.location ≠ ""
  post := fun i o => (o.valid = true ↔ i.location = "registered") ∧
                     (o.valid = false ↔ i.location = "deregistered") ∧
                     o.location = i.location

example : Spec.pre { mobileNumber := "1234567890", location := "registered" } ∧
          Spec.post { mobileNumber := "1234567890", location := "registered" }
                    { valid := true, location := "registered" } := by
  unfold Spec; decide
