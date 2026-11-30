import ContractForge
open ContractForge

-- 3.2.1.3/S3: It shall be possible to update all non-protected parameter values, i.e. those not used by operations at observing level.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  paramValues : List String
  protectedParams : List String
  deriving DecidableEq, Repr

structure Output where
  updated : Bool
  paramValues : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.paramValues.length > 0 ∧ i.protectedParams.length > 0
  post := fun i o =>
    o.updated = true ∧
    o.paramValues.length = i.paramValues.length ∧
    ∀ p ∈ i.paramValues, p ∉ i.protectedParams →
      (o.paramValues.contains p ↔ i.paramValues.contains p)

example : Spec.pre { paramValues := ["a", "b", "c"], protectedParams := ["d", "e"] } ∧
          Spec.post { paramValues := ["a", "b", "c"], protectedParams := ["d", "e"] }
                    { updated := true, paramValues := ["a", "b", "c"] } := by
  unfold Spec; decide
