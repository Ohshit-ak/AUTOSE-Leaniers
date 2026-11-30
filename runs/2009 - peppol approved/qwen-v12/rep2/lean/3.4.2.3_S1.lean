import ContractForge
open ContractForge

-- 3.4.2.3/S1: Description Work package 2 will use the PEPPOL infrastructure for discovering addressing information which is typically stored in a registry.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  identifier : String
  deriving DecidableEq, Repr

structure Output where
  found     : Bool
  address   : String
  deriving DecidableEq, Repr

-- IMPL: Use the PEPPOL infrastructure to discover addressing information.
def Spec : Contract Input Output where
  pre  := fun i => i.identifier ≠ ""
  post := fun i o => (o.found = true ↔ i.identifier ≠ "" ∧
                      o.address = "http://example.com/addressing/" ++ i.identifier)

example : Spec.pre { identifier := "PEPPOL123" } ∧ Spec.post { identifier := "PEPPOL123" } { found := true, address := "http://example.com/addressing/PEPPOL123" } := by
  unfold Spec; decide
