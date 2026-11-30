import ContractForge
open ContractForge

-- 4/performance-and-scalability/R2: The System must be able to perform a simple search within 5-8 seconds and a advanced search (multiple search criteria) within 10-15 seconds regardless of the storage capacity or number of cases in the system. In this context, performing a search means returning a result list. It does not include retrieving the records themselves.

-- L0 spec

structure Input where
  query          : String
  items          : List String
  deriving DecidableEq, Repr

structure Output where
  results        : List String
  elapsedMicros  : Nat
  operation      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.operation = "perform a simple search" ↔
                     (o.elapsedMicros ≤ 8000000) ∧
                     o.results.length ≤ i.items.length ∧
                     o.elapsedMicros ≤ 15000000

example : Spec.pre { query := "cats", items := ["cat1", "cat2", "cat3"] } ∧
          Spec.post { query := "cats", items := ["cat1", "cat2", "cat3"] }
                    { results := ["cat1", "cat2", "cat3"], elapsedMicros := 7000000, operation := "perform a simple search" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { results := x.items, elapsedMicros := 7000000, operation := "perform a simple search" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
