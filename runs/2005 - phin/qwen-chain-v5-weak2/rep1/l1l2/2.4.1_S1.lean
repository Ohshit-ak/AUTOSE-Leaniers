import ContractForge
open ContractForge

-- 2.4.1/S1: Systems supporting OM should allow for analytical searches based upon multiple criteria.

-- L0 spec

structure Input where
  criteria : List String
  data     : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ [] ∧ i.data ≠ []
  post := fun i o =>
    (∀ r ∈ o.results, r ∈ i.data ∧ i.criteria.any (fun c => String.contains r c)) ∧
    (o.message = "No results were found." ↔ o.results = [])

example : Spec.pre { criteria := ["infectious", "disease"], data := ["infectious disease A", "infectious disease B", "non-infectious condition"] } ∧ Spec.post { criteria := ["infectious", "disease"], data := ["infectious disease A", "infectious disease B", "non-infectious condition"] } { results := [], message := "No results were found." } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  found : List String
  deriving DecidableEq, Repr

def FindMatchesContract : Contract Input Mid where
  pre  := fun i => i.criteria ≠ [] ∧ i.data ≠ []
  post := fun i m => ∀ r ∈ m.found, r ∈ i.data ∧ i.criteria.any (fun c => String.contains r c)

def ShowResultsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (∀ r ∈ o.results, r ∈ m.found) ∧
                     (o.message = "No results were found." ↔ o.results = [])

theorem po1 : Contract.Compatible FindMatchesContract ShowResultsContract := by
  discharge_po1 [FindMatchesContract, ShowResultsContract, Spec]

theorem po2 : Contract.Refines (FindMatchesContract.seq ShowResultsContract) Spec := by
  discharge_po2 [FindMatchesContract, ShowResultsContract, Spec]

-- L2 FindMatchesContract (success=True)

def FindMatchesContractImpl (x : Input) : Mid :=
  { found := x.criteria.filter (fun r => decide (r ∈ x.data ∧ x.criteria.any (fun c => String.contains r c))) }

theorem FindMatchesContractImpl_ok : FindMatchesContract.Satisfies FindMatchesContractImpl := by
  discharge_po3 [FindMatchesContract, FindMatchesContractImpl]

-- L2 ShowResultsContract (success=False)

def ShowResultsContractImpl (x : Mid) : Output :=
  { results := x.found.filter (fun r => r ∈ x.found),
    message := if x.found = [] then "No results were found." else "" }
