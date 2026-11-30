import ContractForge
open ContractForge

-- REQ-3#2: There will be a tick box to allow the user to choose to include video host searching in the search.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  includeHost : Bool
  query       : String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  includeHost : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => (o.results.length = 0 ↔ i.includeHost = false) ∧
                     (o.results.length > 0 → i.includeHost = true) ∧
                     o.includeHost = i.includeHost

example : Spec.pre { includeHost := false, query := "cats" } ∧
          Spec.post { includeHost := false, query := "cats" }
                    { results := [], includeHost := false } := by
  unfold Spec; decide
