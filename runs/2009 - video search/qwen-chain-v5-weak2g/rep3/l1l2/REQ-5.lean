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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  found : List String
  deriving DecidableEq, Repr

def FindMatchesContract : Contract Input Mid where
  pre  := fun i => i.query ≠ ""
  post := fun i m => ∀ t ∈ m.found, t ∈ i.torrents ∧ Wanted i t = true

def ShowResultsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o =>
    (o.results.length = 0 → o.message = "No results were found for this search.") ∧
    (o.message = "" ↔ o.results.length > 0) ∧
    (∀ t ∈ o.results, t ∈ m.found)

theorem po1 : Contract.Compatible FindMatchesContract ShowResultsContract := by
  discharge_po1 [FindMatchesContract, ShowResultsContract, Spec]

theorem po2 : Contract.Refines (FindMatchesContract.seq ShowResultsContract) Spec := by
  discharge_po2 [FindMatchesContract, ShowResultsContract, Spec]

-- L2 FindMatchesContract (success=True)

def FindMatchesContractImpl (x : Input) : Mid :=
  { found := x.torrents.filter (fun t => decide (t ∈ x.torrents ∧ Wanted x t = true)) }

theorem FindMatchesContractImpl_ok : FindMatchesContract.Satisfies FindMatchesContractImpl := by
  discharge_po3 [FindMatchesContract, FindMatchesContractImpl]

-- L2 ShowResultsContract (success=True)

def ShowResultsContractImpl (x : Mid) : Output :=
  { results := x.found.filter (fun t => t ∈ x.found),
    message := if (List.length (x.found.filter (fun t => t ∈ x.found))) = 0 then
                "No results were found for this search."
              else
                "" }

theorem ShowResultsContractImpl_ok : ShowResultsContract.Satisfies ShowResultsContractImpl := by
  discharge_po3 [ShowResultsContract, ShowResultsContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ShowResultsContractImpl ∘ FindMatchesContractImpl) :=
  Contract.system_sound po1 po2 FindMatchesContractImpl_ok ShowResultsContractImpl_ok
