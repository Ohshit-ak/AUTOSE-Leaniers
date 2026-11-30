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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  found : List String
  deriving DecidableEq, Repr

def FindMatchesContract : Contract Input Mid where
  pre  := fun i => i.criteria.length > 0
  post := fun i m => ∀ it ∈ m.found, it ∈ i.data ∧ i.criteria.all (fun c => MatchCriteria c it)

def ShowResultsContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => (∀ it ∈ o.results, it ∈ m.found) ∧
                     (o.message = "No results were found." ↔ o.results = [])



theorem po1 : Contract.Compatible FindMatchesContract ShowResultsContract := by
  discharge_po1 [FindMatchesContract, ShowResultsContract, Spec]

theorem po2 : Contract.Refines (FindMatchesContract.seq ShowResultsContract) Spec := by
  discharge_po2 [FindMatchesContract, ShowResultsContract, Spec]

-- L2 FindMatchesContract (success=True)

def FindMatchesContractImpl (x : Input) : Mid :=
  { found := x.criteria.filter (fun it => decide (it ∈ x.data ∧ x.criteria.all (fun c => MatchCriteria c it))) }

theorem FindMatchesContractImpl_ok : FindMatchesContract.Satisfies FindMatchesContractImpl := by
  discharge_po3 [FindMatchesContract, FindMatchesContractImpl]

-- L2 ShowResultsContract (success=False)

def ShowResultsContractImpl (x : Mid) : Output :=
  { results := x.found.filter (fun it => it ∈ x.found),
    message := if x.found = [] then "No results were found." else "" }
