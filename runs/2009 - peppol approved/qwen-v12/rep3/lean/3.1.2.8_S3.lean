import ContractForge
open ContractForge

-- 3.1.2.8/S3: If an economic operator decides to participate in a particular Call for Tender he can directly retrieve the relevant criteria and evidences by using the information published in the Call for Tender.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callForTender : String
  criteria      : List String
  evidences     : List String
  deriving DecidableEq, Repr

structure Output where
  relevantCriteria : List String
  relevantEvidences : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callForTender ≠ ""
  post := fun i o => 
    (o.relevantCriteria.length = i.criteria.length ∧
     o.relevantEvidences.length = i.evidences.length ∧
     ∀ c ∈ i.criteria, ∃ r ∈ o.relevantCriteria, r = c ∧
     ∀ e ∈ i.evidences, ∃ r ∈ o.relevantEvidences, r = e)

example : Spec.pre { callForTender := "CT-123", criteria := ["c1", "c2"], evidences := ["e1", "e2"] } ∧
          Spec.post { callForTender := "CT-123", criteria := ["c1", "c2"], evidences := ["e1", "e2"] }
                    { relevantCriteria := ["c1", "c2"], relevantEvidences := ["e1", "e2"] } := by
  unfold Spec; decide
