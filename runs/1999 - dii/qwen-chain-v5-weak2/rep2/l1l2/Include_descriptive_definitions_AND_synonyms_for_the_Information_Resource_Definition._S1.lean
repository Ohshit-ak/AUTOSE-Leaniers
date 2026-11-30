import ContractForge
open ContractForge

-- Include descriptive definitions AND synonyms for the Information Resource Definition./S1: Initially, the Registry will not have keyword, thesaurus, or ontology support but it will have a substring search for a number of fields, including definition.

-- L0 spec

structure Input where
  definition : String
  deriving DecidableEq, Repr

structure Output where
  found     : Bool
  definition: String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.definition ≠ ""
  post := fun i o => o.found ↔
    (i.definition.length ≤ 100) ∧
    (o.definition = i.definition) ∧
    (o.found = true ↔
      i.definition.length ≤ 100 ∧
      i.definition.toList.any (fun c => c.isAlphanum))

example : Spec.pre { definition := "A1" } ∧
          Spec.post { definition := "A1" }
                    { found := true, definition := "A1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { found := (x.definition.length ≤ 100),
    definition := x.definition }
