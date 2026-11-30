import ContractForge
open ContractForge

-- 5.4.2/S1: Upon switch on, the Cab radio shall be registered with a mobile network (see section 10.5).
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  registrationStatus : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network : String
  registrationStatus : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registrationStatus ≠ ""
  post := fun i o => o.registered = true ∧
                     (o.network = "mobile" ↔ o.registered = true) ∧
                     i.registrationStatus = o.registrationStatus

example : Spec.pre { registrationStatus := "registered" } ∧
          Spec.post { registrationStatus := "registered" }
                    { registered := true, network := "mobile", registrationStatus := "registered" } := by
  unfold Spec; decide
