import ContractForge
open ContractForge

-- REQ-3#2: There will be a tick box to allow the user to choose to include video host searching in the search.

-- L0 spec

structure Input where
  includeHost : Bool
  searchQuery : String
  deriving DecidableEq, Repr

structure Output where
  includeHost : Bool
  results     : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.searchQuery ≠ ""
  post := fun i o =>
    o.includeHost = i.includeHost ∧
    (o.includeHost = true → o.results.length > 0) ∧
    (o.includeHost = true → ∃ r ∈ o.results, r = i.searchQuery) ∧
    (o.includeHost = false → o.results = [])

example : Spec.pre { includeHost := true, searchQuery := "tutorial" } ∧
          Spec.post { includeHost := true, searchQuery := "tutorial" }
                    { includeHost := true, results := ["tutorial"] } := by
  unfold Spec; decide

example : Spec.pre { includeHost := false, searchQuery := "tutorial" } ∧
          Spec.post { includeHost := false, searchQuery := "tutorial" }
                    { includeHost := false, results := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  includeHost : Bool
  found       : List String
  deriving DecidableEq, Repr

def ComputeResultsContract : Contract Input Mid where
  pre  := fun i => i.searchQuery ≠ ""
  post := fun i m => m.includeHost = i.includeHost ∧
                     (m.includeHost = true → m.found.length > 0) ∧
                     (m.includeHost = true → ∃ r ∈ m.found, r = i.searchQuery) ∧
                     (m.includeHost = false → m.found = [])

def ShowResultsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.includeHost = m.includeHost ∧
                     o.results = m.found ∧
                     (m.includeHost = true → o.results.length > 0) ∧
                     (m.includeHost = true → ∃ r ∈ o.results, r = m.found.headD "") ∧
                     (m.includeHost = false → o.results = [])

theorem po1 : Contract.Compatible ComputeResultsContract ShowResultsContract := by
  discharge_po1 [ComputeResultsContract, ShowResultsContract, Spec]

theorem po2 : Contract.Refines (ComputeResultsContract.seq ShowResultsContract) Spec := by
  discharge_po2 [ComputeResultsContract, ShowResultsContract, Spec]

-- L2 ComputeResultsContract (success=True)

def ComputeResultsContractImpl (x : Input) : Mid :=
  { includeHost := x.includeHost,
    found := if x.includeHost then [x.searchQuery] else [] }

theorem ComputeResultsContractImpl_ok : ComputeResultsContract.Satisfies ComputeResultsContractImpl := by
  discharge_po3 [ComputeResultsContract, ComputeResultsContractImpl]

-- L2 ShowResultsContract (success=False)

def ShowResultsContractImpl (x : Mid) : Output :=
  { includeHost := x.includeHost,
    results := if x.includeHost then x.found else [] }
