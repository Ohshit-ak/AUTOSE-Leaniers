import ContractForge
open ContractForge

-- 11.2.1.9: 11.2.1.9 The functional addressing scheme shall be independent of specific configurations of mobile and terminal equipment. For example, the functional number of a conductor on board a particular train shall be the same irrespective of whether the conductor accesses the network through the Cab radio or has a separate dedicated EIRENE mobile. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  functionalNumber : String
  configuration    : String
  deriving DecidableEq, Repr

structure Output where
  functionalNumber : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ ""
  post := fun i o => o.functionalNumber = i.functionalNumber

example : Spec.pre { functionalNumber := "12345", configuration := "Cab radio" } ∧
          Spec.post { functionalNumber := "12345", configuration := "Cab radio" }
                    { functionalNumber := "12345" } := by
  unfold Spec; decide
