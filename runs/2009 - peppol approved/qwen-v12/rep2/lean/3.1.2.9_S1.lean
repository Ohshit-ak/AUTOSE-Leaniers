import ContractForge
open ContractForge

-- 3.1.2.9/S1: Description If an economic operator decides to participate in a particular Call for Tender he can directly retrieve information about relevant evidences and related criteria by using the information published in the Call for Tender.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  evidences : List String
  criteria  : List String
  deriving DecidableEq, Repr

structure Output where
  relevantEvidences : List String
  relevantCriteria  : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.evidences.Nodup ∧ i.criteria.Nodup
  post := fun i o => o.relevantEvidences ⊆ i.evidences ∧
                     o.relevantCriteria  ⊆ i.criteria ∧
                     o.relevantEvidences ≠ [] ∧
                     o.relevantCriteria  ≠ []

example : Spec.pre { evidences := ["e1", "e2"], criteria := ["c1", "c2"] } ∧
          Spec.post { evidences := ["e1", "e2"], criteria := ["c1", "c2"] }
                    { relevantEvidences := ["e1"], relevantCriteria := ["c1"] } := by
  unfold Spec; decide
