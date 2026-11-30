import ContractForge
open ContractForge

-- 3.3.2.4/S2: The Call for Tender should contain the definition of specific criteria on qualitative selection and exclusion that are relevant to this particular procurement.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  criteria : List String
  deriving DecidableEq, Repr

structure Output where
  callForTender : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ []
  post := fun i o => 
    (∀ c ∈ i.criteria, o.callForTender.contains c) ∧
    o.callForTender.length > 0

example : Spec.pre { criteria := ["Quality", "Experience", "Reputation"] } ∧
          Spec.post { criteria := ["Quality", "Experience", "Reputation"] }
                    { callForTender := "Quality, Experience, Reputation" } := by
  unfold Spec; decide
