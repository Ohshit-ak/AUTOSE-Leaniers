import ContractForge
open ContractForge

-- 3.4.2.3/S1: Description Work package 2 will use the PEPPOL infrastructure for discovering addressing information which is typically stored in a registry.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { address := if ∃ a ∈ x.registry, a = x.identifier then "http://example.com/" ++ x.identifier else "",
    found := decide (∃ a ∈ x.registry, a = x.identifier) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
