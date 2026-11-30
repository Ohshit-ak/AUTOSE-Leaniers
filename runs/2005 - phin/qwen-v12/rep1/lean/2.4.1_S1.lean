import ContractForge
open ContractForge

-- 2.4.1/S1: Systems supporting OM should allow for analytical searches based upon multiple criteria.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  criteria : List String
  data     : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  message : String
  deriving DecidableEq, Repr

-- an item may be returned: it matches all the criteria
def MatchCriteria (c : String) (d : String) : Bool :=
  d.contains c

def Spec : Contract Input Output where
  pre  := fun i => i.criteria.length > 0
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.data ∧ i.criteria.all (fun c => MatchCriteria c it)) ∧
    (o.message = "No results were found." ↔ o.results = [])

example : Spec.pre { criteria := ["c1", "c2"], data := ["d1", "d2", "c1d2"] } ∧ Spec.post { criteria := ["c1", "c2"], data := ["d1", "d2", "c1d2"] } { results := [], message := "No results were found." } := by
  unfold Spec; decide
