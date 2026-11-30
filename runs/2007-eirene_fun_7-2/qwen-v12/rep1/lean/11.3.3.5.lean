import ContractForge
open ContractForge

-- 11.3.3.5: 11.3.3.5 An EIRENE mobile shall remove the displayed functional number and provide an indication to the user that deregistration has taken place. (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure FunctionalNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  functionalNumber : FunctionalNumber
  userIndication   : String
  deriving DecidableEq, Repr

structure Output where
  userIndication : String
  succeeded      : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber.number ≠ ""
  post := fun i o => (o.succeeded = true ↔ i.functionalNumber.number = "") ∧
                     (o.userIndication = i.userIndication)

example : Spec.pre { functionalNumber := { number := "12345678" }, userIndication := "Deregistered" } ∧ Spec.post { functionalNumber := { number := "12345678" }, userIndication := "Deregistered" } { userIndication := "Deregistered", succeeded := false } := by
  unfold Spec; decide
