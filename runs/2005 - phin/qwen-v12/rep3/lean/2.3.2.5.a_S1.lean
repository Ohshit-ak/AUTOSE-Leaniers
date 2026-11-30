import ContractForge
open ContractForge

-- 2.3.2.5.a/S1: If the specimen/sample was created from another specimen/sample (e.g., aliquots, and new specimen types created from a source sample), laboratory results for the child specimens/samples must be linked to the corresponding parent specimen/sample.
-- compiles: False · rejects_bad_example: None · checked: False

structure Specimen where
  id          : Nat
  sourceId    : Option Nat
  results     : List String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => 
    ∀ s ∈ o.specimens,
      (s.sourceId = none → s.results = []) ∧
      (s.sourceId = some sid →
        ∃ ps ∈ i.specimens, ps.id = sid ∧
        s.results = ps.results)

example : Spec.pre { specimens := [{ id := 1, sourceId := none, results := ["result1"] },
                                   { id := 2, sourceId := some 1, results := ["result2"] }] } ∧
          Spec.post { specimens := [{ id := 1, sourceId := none, results := ["result1"] },
                                    { id := 2, sourceId := some 1, results := ["result2"] }] }
                    { specimens := [{ id := 1, sourceId := none, results := ["result1"] },
                                    { id := 2, sourceId := some 1, results := ["result2"] }] } := by
  unfold Spec; decide
