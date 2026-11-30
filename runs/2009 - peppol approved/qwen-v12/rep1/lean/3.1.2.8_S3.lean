import ContractForge
open ContractForge

-- 3.1.2.8/S3: If an economic operator decides to participate in a particular Call for Tender he can directly retrieve the relevant criteria and evidences by using the information published in the Call for Tender.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  criteria : List String
  evidence : List String
  deriving DecidableEq, Repr

structure Output where
  criteria : List String
  evidence : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria.Nodup ∧ i.evidence.Nodup
  post := fun i o => (o.criteria = i.criteria) ∧ (o.evidence = i.evidence)

example : Spec.pre { criteria := ["c1", "c2"], evidence := ["e1", "e2"] } ∧
          Spec.post { criteria := ["c1", "c2"], evidence := ["e1", "e2"] }
                    { criteria := ["c1", "c2"], evidence := ["e1", "e2"] } := by
  unfold Spec; decide
