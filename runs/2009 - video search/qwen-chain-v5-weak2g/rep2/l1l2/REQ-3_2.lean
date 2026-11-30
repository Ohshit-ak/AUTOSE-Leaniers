import ContractForge
open ContractForge

-- REQ-3#2: There will be a tick box to allow the user to choose to include video host searching in the search.

-- L0 spec

structure Input where
  includeHost : Bool
  searchQuery : String
  deriving DecidableEq, Repr

structure Output where
  includeHost : Bool
  results     : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.searchQuery ≠ ""
  post := fun i o =>
    o.includeHost = i.includeHost ∧
    (o.includeHost = true → o.results.length > 0) ∧
    (o.includeHost = true → ∃ r ∈ o.results, r = i.searchQuery) ∧
    (o.includeHost = false → o.results = [])

example : Spec.pre { includeHost := true, searchQuery := "tutorial" } ∧
          Spec.post { includeHost := true, searchQuery := "tutorial" }
                    { includeHost := true, results := ["tutorial"] } := by
  unfold Spec; decide

example : Spec.pre { includeHost := false, searchQuery := "tutorial" } ∧
          Spec.post { includeHost := false, searchQuery := "tutorial" }
                    { includeHost := false, results := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { includeHost := x.includeHost,
    results := if x.includeHost then [x.searchQuery] else [] }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
