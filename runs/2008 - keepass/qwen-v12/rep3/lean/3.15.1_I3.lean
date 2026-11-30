import ContractForge
open ContractForge

-- 3.15.1/I3: The third method is to use the system-wide auto-type hot key so that KeePass can search all entries in the database for matching sequences.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  query          : String
  entries        : List String
  deriving DecidableEq, Repr

structure Output where
  results        : List String
  message        : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.entries ∧ it.contains i.query) ∧
    (o.results.length < 100 → ∀ it ∈ i.entries, it.contains i.query → it ∈ o.results) ∧
    o.results.length ≤ 100 ∧
    (o.message = "No results were found." ↔ o.results = [])

example : Spec.pre { query := "cat", entries := ["cat food", "dog food", "cat toy"] } ∧
          Spec.post { query := "cat", entries := ["cat food", "dog food", "cat toy"] }
                    { results := ["cat food", "cat toy"], message := "" } := by
  unfold Spec; decide
