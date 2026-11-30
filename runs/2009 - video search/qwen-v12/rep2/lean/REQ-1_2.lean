import ContractForge
open ContractForge

-- REQ-1#2: Streaming search will share the same search bar with the torrent search.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  query          : String
  deriving DecidableEq, Repr

structure Output where
  results        : List String
  message        : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o =>
    (o.message = "No results were found." ↔ o.results = []) ∧
    (∀ r ∈ o.results, r = i.query) ∧
    o.results.length ≤ 100

example : Spec.pre { query := "example" } ∧
          Spec.post { query := "example" } { results := ["example"], message := "" } := by
  unfold Spec; decide
