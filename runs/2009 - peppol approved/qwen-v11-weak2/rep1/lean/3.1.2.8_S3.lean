import ContractForge
open ContractForge

-- 3.1.2.8/S3: If an economic operator decides to participate in a particular Call for Tender he can directly retrieve the relevant criteria and evidences by using the information published in the Call for Tender.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  criteria : List String
  evidence : List String
  deriving DecidableEq, Repr

structure Output where
  retrievedCriteria : List String
  retrievedEvidence : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ [] ∧ i.evidence ≠ []
  post := fun i o => o.retrievedCriteria = i.criteria ∧
                     o.retrievedEvidence = i.evidence

example : Spec.pre { criteria := ["Criterion 1", "Criterion 2"], evidence := ["Evidence 1", "Evidence 2"] } ∧
          Spec.post { criteria := ["Criterion 1", "Criterion 2"], evidence := ["Evidence 1", "Evidence 2"] }
                    { retrievedCriteria := ["Criterion 1", "Criterion 2"], retrievedEvidence := ["Evidence 1", "Evidence 2"] } := by
  unfold Spec; decide
