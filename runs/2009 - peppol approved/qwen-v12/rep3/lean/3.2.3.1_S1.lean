import ContractForge
open ContractForge

-- 3.2.3.1/S1: A selection of such documents will be included in any VCD; they will be produced by national units according to national legislation.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  documents : List String
  nationalLegislation : String
  deriving DecidableEq, Repr

structure Output where
  vcdDocuments : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.documents ≠ [] ∧ i.nationalLegislation ≠ ""
  post := fun i o => o.vcdDocuments.Nodup ∧
                     (∀ d ∈ o.vcdDocuments, d ≠ "" ∧ d ∈ i.documents) ∧
                     o.vcdDocuments ≠ []

example : Spec.pre { documents := ["doc1", "doc2"], nationalLegislation := "leg1" } ∧
          Spec.post { documents := ["doc1", "doc2"], nationalLegislation := "leg1" }
                    { vcdDocuments := ["doc1", "doc2"] } := by
  unfold Spec; decide
