import ContractForge
open ContractForge

-- 3.4.2.3/S1: Description Work package 2 will use the PEPPOL infrastructure for discovering addressing information which is typically stored in a registry.

-- L0 spec

structure Input where
  registry : List String
  query    : String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  length  : Nat
  deriving DecidableEq, Repr

-- IMPL: Use the PEPPOL infrastructure for discovering addressing information which is stored in a registry.

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => o.results.length ≤ 100 ∧
                     (∀ r ∈ o.results, r ∈ i.registry ∧ r.contains i.query) ∧
                     (o.results.length = 100 → o.results.Nodup)

example : Spec.pre { registry := ["http://example1.com", "http://example2.com", "http://example3.com"], query := "example" } ∧ Spec.post { registry := ["http://example1.com", "http://example2.com", "http://example3.com"], query := "example" } { results := [], length := 2 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := (x.registry.filter (fun r => r.contains x.query)).take 100,
    length := 0 }
