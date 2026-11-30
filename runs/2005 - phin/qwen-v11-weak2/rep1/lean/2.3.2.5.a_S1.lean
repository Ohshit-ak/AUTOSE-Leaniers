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
  pre  := fun i => i.specimens.Nodup
  post := fun i o => o.specimens.length = i.specimens.length ∧
                     ∀ s ∈ o.specimens, s.id = i.specimens.find? (·.sourceId = s.id).get.id ∧
                     (s.sourceId.isSome →
                       s.results.length = 1 ∧
                       ∃ p ∈ i.specimens, p.id = s.sourceId.get ∧
                       p.results.length = 1 ∧
                       s.results.head = p.results.head)

example : Spec.pre { specimens := [{ id := 1, sourceId := none, results := ["result1"] },
                                    { id := 2, sourceId := some 1, results := ["result2"] }] } ∧
          Spec.post { specimens := [{ id := 1, sourceId := none, results := ["result1"] },
                                    { id := 2, sourceId := some 1, results := ["result1"] }] }
                    { specimens := [{ id := 1, sourceId := none, results := ["result1"] },
                                    { id := 2, sourceId := some 1, results := ["result1"] }] } := by
  unfold Spec; decide
