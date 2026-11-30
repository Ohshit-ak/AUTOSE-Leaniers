import ContractForge
open ContractForge

-- REQ-5: If no results are found on a search it will display a message "No results were found for this search."
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  query          : String
  torrents       : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  message : String
  deriving DecidableEq, Repr

-- an item may be returned: it matches the query
def Wanted (i : Input) (t : String) : Bool :=
  t.contains i.query

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ t ∈ o.results, t ∈ i.torrents ∧ Wanted i t = true) ∧
    (o.results.length = 0 → o.message = "No results were found for this search.") ∧
    (o.message = "" ↔ o.results.length > 0)

example : Spec.pre { query := "star", torrents := ["star.torrent", "planets.torrent"] } ∧
          Spec.post { query := "star", torrents := ["star.torrent", "planets.torrent"] }
                    { results := [], message := "No results were found for this search." } := by
  unfold Spec; decide
