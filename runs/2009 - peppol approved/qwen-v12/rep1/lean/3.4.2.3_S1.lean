import ContractForge
open ContractForge

-- 3.4.2.3/S1: Description Work package 2 will use the PEPPOL infrastructure for discovering addressing information which is typically stored in a registry.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  identifier : String
  registry   : List String
  deriving DecidableEq, Repr

structure Output where
  address    : String
  found      : Bool
  deriving DecidableEq, Repr

-- IMPL: Use the PEPPOL infrastructure to discover addressing information from a registry.

def Spec : Contract Input Output where
  pre  := fun i => i.identifier ≠ "" ∧ i.registry.Nodup
  post := fun i o => (o.found = true ↔ ∃ a ∈ i.registry, a = i.identifier) ∧
                     (o.found = true → o.address ≠ "")

example : Spec.pre { identifier := "ID123", registry := ["ID123", "ID456"] } ∧
          Spec.post { identifier := "ID123", registry := ["ID123", "ID456"] }
                    { found := true, address := "http://example.com/address123" } := by
  unfold Spec; decide
