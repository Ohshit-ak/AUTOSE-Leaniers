import ContractForge
open ContractForge

-- REQ-1#2: Streaming search will share the same search bar with the torrent search.

-- L0 spec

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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  found : List String
  deriving DecidableEq, Repr

def FindMatchesContract : Contract Input Mid where
  pre  := fun i => True
  post := fun i m => ∀ r ∈ m.found, r = i.query

def ShowResultsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.message = "No results were found." ↔ o.results = []) ∧
                     (∀ r ∈ o.results, r ∈ m.found) ∧
                     o.results.length ≤ 100

theorem po1 : Contract.Compatible FindMatchesContract ShowResultsContract := by
  discharge_po1 [FindMatchesContract, ShowResultsContract, Spec]

theorem po2 : Contract.Refines (FindMatchesContract.seq ShowResultsContract) Spec := by
  discharge_po2 [FindMatchesContract, ShowResultsContract, Spec]

-- L2 FindMatchesContract (success=True)

def FindMatchesContractImpl (x : Input) : Mid :=
  { found := [x.query] }

theorem FindMatchesContractImpl_ok : FindMatchesContract.Satisfies FindMatchesContractImpl := by
  discharge_po3 [FindMatchesContract, FindMatchesContractImpl]

-- L2 ShowResultsContract (success=False)

def ShowResultsContractImpl (x : Mid) : Output :=
  { results := (x.found.filter (fun r => decide (r ∈ x.found))).take 100,
    message := if x.found.filter (fun r => decide (r ∈ x.found)).length = 0 then "No results were found." else "" }
