import ContractForge
open ContractForge

-- 11.3.3.5: 11.3.3.5 An EIRENE mobile shall remove the displayed functional number and provide an indication to the user that deregistration has taken place. (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure FunctionalNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  functionalNumber : FunctionalNumber
  userIndication   : Bool
  deriving DecidableEq, Repr

structure Output where
  userIndication   : Bool
  functionalNumber : Option FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userIndication = true
  post := fun i o => o.userIndication = true ∧
                     o.functionalNumber = none ∧
                     (o.functionalNumber = none ↔ i.functionalNumber.number ≠ "")

example : Spec.pre { functionalNumber := { number := "12345" }, userIndication := true } ∧
          Spec.post { functionalNumber := { number := "12345" }, userIndication := true }
                     { userIndication := true, functionalNumber := none } := by
  unfold Spec; decide
