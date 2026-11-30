import ContractForge
open ContractForge

-- 3.4.2.3/S1: Description Work package 2 will use the PEPPOL infrastructure for discovering addressing information which is typically stored in a registry.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { found := decide (x.identifier ≠ ""), address := "http://example.com/addressing/" ++ x.identifier }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
