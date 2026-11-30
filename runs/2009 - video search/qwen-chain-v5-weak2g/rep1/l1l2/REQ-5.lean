import ContractForge
open ContractForge

-- REQ-5: If no results are found on a search it will display a message "No results were found for this search."

-- L0 spec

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

-- L1 architecture (mode=chain, success=False)

structure Mid where
  found : List String
  deriving DecidableEq, Repr

def FindMatchesContract : Contract Input Mid where
  pre  := fun i => i.query ≠ ""
  post := fun i m => ∀ t ∈ m.found, t ∈ i.torrents ∧ Wanted i t = true

def ShowResultsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o =>
    (m.found.length = 0 → o.message = "No results were found for this search.") ∧
    (o.message = "" ↔ m.found.length > 0)
