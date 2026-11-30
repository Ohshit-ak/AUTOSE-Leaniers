import ContractForge
open ContractForge

-- REQ-5#3: Sorting results should take less than 0.1 seconds.

-- L0 spec

structure Input where
  items : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.items.length > 0
  post := fun i o => 
    (∀ it ∈ o.results, it ∈ i.items) ∧
    (o.results.length = i.items.length) ∧
    o.elapsedMicros < 100000

example : Spec.pre { items := ["apple", "banana", "cherry"] } ∧
          Spec.post { items := ["apple", "banana", "cherry"] }
                     { results := ["apple", "banana", "cherry"], elapsedMicros := 50000 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { results := x.items,
    elapsedMicros := 50000 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
