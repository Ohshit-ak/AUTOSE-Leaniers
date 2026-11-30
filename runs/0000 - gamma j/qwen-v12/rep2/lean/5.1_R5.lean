import ContractForge
open ContractForge

-- 5.1/R5: The system shall be able to search for a specified product in less than 1 second.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  products : List String
  query    : String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => o.results.length ≤ 10 ∧
                     o.elapsedMicros < 1000000 ∧
                     (o.results = [] ↔ i.query ∉ i.products) ∧
                     (o.results ≠ [] → ∃ p ∈ i.products, p = i.query)

example : Spec.pre { products := ["apple", "banana", "cherry"], query := "banana" } ∧
          Spec.post { products := ["apple", "banana", "cherry"], query := "banana" }
                    { results := ["banana"], elapsedMicros := 500000 } := by
  unfold Spec; decide
