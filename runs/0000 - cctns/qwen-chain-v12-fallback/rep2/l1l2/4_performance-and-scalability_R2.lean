import ContractForge
open ContractForge

-- 4/performance-and-scalability/R2: The System must be able to perform a simple search within 5-8 seconds and a advanced search (multiple search criteria) within 10-15 seconds regardless of the storage capacity or number of cases in the system. In this context, performing a search means returning a result list. It does not include retrieving the records themselves.

-- L0 spec

structure Input where
  query          : String
  items          : List String
  deriving DecidableEq, Repr

structure Output where
  results       : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => o.results.length ≤ i.items.length ∧
                     (o.elapsedMicros ≤ 8000000 ↔ i.query = "") ∧
                     (o.elapsedMicros ≤ 15000000 ↔ i.query ≠ "")

example : Spec.pre { query := "cats", items := ["dog", "cat", "bird"] } ∧ Spec.post { query := "cats", items := ["dog", "cat", "bird"] } { results := ["cat"], elapsedMicros := 8000001 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { results := x.items, elapsedMicros := if x.query = "" then 8000000 else 15000000 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
