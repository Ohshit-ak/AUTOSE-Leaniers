import ContractForge
open ContractForge

-- REQ-3#2: There will be a tick box to allow the user to choose to include video host searching in the search.
-- compiles: True · rejects_bad_example: True · checked: True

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
