import ContractForge
open ContractForge

-- 3.4.2.3/S1: Description Work package 2 will use the PEPPOL infrastructure for discovering addressing information which is typically stored in a registry.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  registry : List String
  query    : String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

-- IMPL: Use the PEPPOL infrastructure for discovering addressing information which is typically stored in a registry.

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => o.results.length ≤ 100 ∧
                     (∀ r ∈ o.results, r ∈ i.registry ∧ r.contains i.query) ∧
                     (o.results.length = 100 → o.results.Nodup)

example : Spec.pre { registry := ["http://example.com/address1", "http://example.com/address2"], query := "address1" } ∧ Spec.post { registry := ["http://example.com/address1", "http://example.com/address2"], query := "address1" } { results := [] } := by
  unfold Spec; decide
