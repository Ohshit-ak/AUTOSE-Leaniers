import ContractForge
open ContractForge

-- 11.3.15/S1: Deregistration of a functional number shall not be carried out until registration of the functional number has been carried out and confirmed as being successful.
-- compiles: True · rejects_bad_example: True · checked: True

structure FunctionalNumber where
  id : Nat
  registrationStatus : String
  deregistrationStatus : String
  deriving DecidableEq, Repr

structure Input where
  fn : FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  deregistered : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.fn.registrationStatus = "registered and confirmed"
  post := fun i o => (o.deregistered = true ↔
    i.fn.deregistrationStatus = "deregistered" ∧
    i.fn.registrationStatus = "registered and confirmed")

example : Spec.pre { fn := { id := 1, registrationStatus := "registered and confirmed", deregistrationStatus := "not deregistered" } } ∧
          Spec.post { fn := { id := 1, registrationStatus := "registered and confirmed", deregistrationStatus := "not deregistered" } }
                    { deregistered := false } := by
  unfold Spec; decide
