import ContractForge
open ContractForge

-- REQ-1: Torrent search will share the same search bar with the streaming search.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  query          : String
  streaming      : Bool
  deriving DecidableEq, Repr

structure Output where
  results        : List String
  message        : String
  streaming      : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ r ∈ o.results, r = i.query) ∧
    (o.message = "No results were found." ↔ o.results = []) ∧
    (o.streaming = i.streaming)

example : Spec.pre { query := "cats", streaming := true } ∧
          Spec.post { query := "cats", streaming := true }
                    { results := ["cats"], message := "", streaming := true } := by
  unfold Spec; decide
