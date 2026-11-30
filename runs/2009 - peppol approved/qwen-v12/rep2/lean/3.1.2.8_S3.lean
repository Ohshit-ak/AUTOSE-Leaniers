import ContractForge
open ContractForge

-- 3.1.2.8/S3: If an economic operator decides to participate in a particular Call for Tender he can directly retrieve the relevant criteria and evidences by using the information published in the Call for Tender.
-- compiles: True · rejects_bad_example: True · checked: True

structure CallForTender where
  criteria : List String
  evidences : List String
  deriving DecidableEq, Repr

structure Input where
  tenderId : Nat
  deriving DecidableEq, Repr

structure Output where
  criteria : List String
  evidences : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tenderId > 0
  post := fun i o => o.criteria = [toString i.tenderId, toString i.tenderId] ∧
                     o.evidences = [toString i.tenderId, toString i.tenderId]

example : Spec.pre { tenderId := 1 } ∧ Spec.post { tenderId := 1 } { criteria := ["1", "1"], evidences := ["1", "1"] } := by
  unfold Spec; decide
