import ContractForge
open ContractForge

-- 3.3.2.4/S3: If an economic operator decides to participate in a particular procurement procedure he can directly retrieve the relevant criteria by using the information published in the contract notice.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  criteria : List String
  deriving DecidableEq, Repr

structure Output where
  retrieved : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ []
  post := fun i o => o.retrieved = i.criteria

example : Spec.pre { criteria := ["c1", "c2", "c3"] } ∧
          Spec.post { criteria := ["c1", "c2", "c3"] }
                    { retrieved := ["c1", "c2", "c3"] } := by
  unfold Spec; decide
