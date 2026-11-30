import ContractForge
open ContractForge

-- 2.4.1/S1: Systems supporting OM should allow for analytical searches based upon multiple criteria.
-- compiles: True · rejects_bad_example: None · checked: False

structure AnalysisCriteria where
  category : String
  subcategory : String
  status : String
  deriving DecidableEq, Repr

structure Input where
  criteria : List AnalysisCriteria
  analyses : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria.Nodup
  post := fun i o =>
    (∀ r ∈ o.results, r ∈ i.analyses ∧
      ∃ c ∈ i.criteria, c.category = r ∧
      ∃ s ∈ i.criteria, s.subcategory = r ∧
      ∃ t ∈ i.criteria, t.status = r) ∧
    o.results.length ≤ 100

example : Spec.pre { criteria := [{ category := "Epidemic", subcategory := "Virus", status := "Active" }], analyses := ["Epidemic", "Pandemic", "Outbreak"] } ∧ Spec.post { criteria := [{ category := "Epidemic", subcategory := "Virus", status := "Active" }], analyses := ["Epidemic", "Pandemic", "Outbreak"] } { results := [] } := by
  unfold Spec; decide
