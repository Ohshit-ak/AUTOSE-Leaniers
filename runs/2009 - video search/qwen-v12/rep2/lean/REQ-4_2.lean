import ContractForge
open ContractForge

-- REQ-4#2: There will be a tick box to allow the user to choose to include video link searching in the search.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  includeVideoLinks : Bool
  query             : String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => (o.results.length = 0 ↔ i.includeVideoLinks = false) ∧
                     (i.includeVideoLinks = true → o.results.length > 0)

example : Spec.pre { includeVideoLinks := true, query := "cats" } ∧
          Spec.post { includeVideoLinks := true, query := "cats" }
                    { results := ["https://example.com/cats.mp4"] } := by
  unfold Spec; decide
