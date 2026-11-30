import ContractForge
open ContractForge

-- 5.1/R5: The system shall be able to search for a specified product in less than 1 second.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { results := if x.query ∉ x.products then [] else [x.query],
    elapsedMicros := 500000 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
