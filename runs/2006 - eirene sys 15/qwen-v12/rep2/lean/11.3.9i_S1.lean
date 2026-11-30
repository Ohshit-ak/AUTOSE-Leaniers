import ContractForge
open ContractForge

-- 11.3.9i/S1: In the event of a registration procedure failing owing to the functional number already being registered to another mobile, the Cab radio shall be capable of providing the user with the ability to perform automatically the forced de-registration of the previously registered mobile and the registration of this functional number to the user's mobile.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functionalNumber : String
  registeredMobiles : List String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  newRegistration : Bool
  deRegistration : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ ""
  post := fun i o => (o.success = true ↔
    (o.newRegistration = true ∧ o.deRegistration = true) ∧
    (∃ m ∈ i.registeredMobiles, m = i.functionalNumber) ∧
    ∃ m ∈ i.registeredMobiles, m ≠ i.functionalNumber)

example : Spec.pre { functionalNumber := "1234567890", registeredMobiles := ["1234567890", "9876543210"] } ∧
          Spec.post { functionalNumber := "1234567890", registeredMobiles := ["1234567890", "9876543210"] }
                    { success := true, newRegistration := true, deRegistration := true } := by
  unfold Spec; decide
