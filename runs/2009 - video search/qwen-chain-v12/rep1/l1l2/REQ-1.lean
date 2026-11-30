import ContractForge
open ContractForge

-- REQ-1: Torrent search will share the same search bar with the streaming search.

-- L0 spec

structure Input where
  query          : String
  streaming      : Bool
  torrent        : Bool
  results        : List String
  deriving DecidableEq, Repr

structure Output where
  results       : List String
  message       : String
  deriving DecidableEq, Repr

-- an item may be returned: it matches the query, and it is not filtered out
def Wanted (i : Input) (r : String) : Bool :=
  r = i.query

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ r ∈ o.results, Wanted i r = true) ∧
    (o.results.length < 100 → ∀ r ∈ i.results, Wanted i r = true → r ∈ o.results) ∧
    o.results.length ≤ 100 ∧
    (o.message = "No results were found." ↔ o.results = []) ∧
    (o.results.length = 100 → o.message = "Showing top 100 results.")

example : Spec.pre { query := "cats", streaming := true, torrent := false, results := [] } ∧
          Spec.post { query := "cats", streaming := true, torrent := false, results := [] }
                    { results := ["cats"], message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  results : List String
  deriving DecidableEq, Repr

def ComputeResultsContract : Contract Input Mid where
  pre  := fun i => i.query ≠ ""
  post := fun i m => ∀ r ∈ m.results, Wanted i r = true

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.results.length ≤ 100 ∧
                     (o.message = "No results were found." ↔ o.results = []) ∧
                     (o.results.length = 100 → o.message = "Showing top 100 results.") ∧
                     (∀ r ∈ o.results, r ∈ m.results)
