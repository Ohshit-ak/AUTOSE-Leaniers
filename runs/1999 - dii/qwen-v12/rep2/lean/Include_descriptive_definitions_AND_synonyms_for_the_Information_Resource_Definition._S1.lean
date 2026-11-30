import ContractForge
open ContractForge

-- Include descriptive definitions AND synonyms for the Information Resource Definition./S1: Initially, the Registry will not have keyword, thesaurus, or ontology support but it will have a substring search for a number of fields, including definition.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  definition : String
  deriving DecidableEq, Repr

structure Output where
  found : Bool
  results : List Input
  deriving DecidableEq, Repr

-- A definition is found if it contains the search term as a substring
def SubstringSearch (searchTerm : String) (definition : String) : Bool :=
  definition.contains searchTerm

def Spec : Contract Input Output where
  pre  := fun i => i.definition ≠ ""
  post := fun i o => (o.found = true ↔
    SubstringSearch i.definition i.definition) ∧
    (o.found = false → o.results = [])

example : Spec.pre { definition := "A definition of a resource." } ∧
          Spec.post { definition := "A definition of a resource." }
                    { found := true, results := [{ definition := "A definition of a resource." }] } := by
  unfold Spec; decide
