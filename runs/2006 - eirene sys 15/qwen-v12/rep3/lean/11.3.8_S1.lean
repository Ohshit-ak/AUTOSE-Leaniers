import ContractForge
open ContractForge

-- 11.3.8/S1: The network operator shall implement the required functionality to validate the information exchanged between the mobile and network on registration and deregistration.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  msisdn   : String
  imsi     : String
  location : String
  deriving DecidableEq, Repr

structure Output where
  valid   : Bool
  msisdn  : String
  imsi    : String
  location: String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.msisdn ≠ "" ∧ i.imsi ≠ "" ∧ i.location ≠ ""
  post := fun i o => (o.valid = true ↔
    i.location = "valid_location" ∧
    (i.msisdn = o.msisdn ∨ i.msisdn = "wildcard") ∧
    (i.imsi = o.imsi ∨ i.imsi = "wildcard"))

example : Spec.pre { msisdn := "1234567890", imsi := "1234567890", location := "valid_location" } ∧
          Spec.post { msisdn := "1234567890", imsi := "1234567890", location := "valid_location" }
                    { valid := true, msisdn := "1234567890", imsi := "1234567890", location := "valid_location" } := by
  unfold Spec; decide
