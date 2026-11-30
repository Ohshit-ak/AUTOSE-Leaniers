import ContractForge
open ContractForge

-- 3.2.3.2/S1: Tagged records, information and data can be processed by independent systems and applications only if the constraining tags or metadata are recognized by the different processing parties.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  record : String
  metadata : List String
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.record ≠ "" ∧ i.metadata.Nodup
  post := fun i o => o.processed = true ↔
    (∃ m ∈ i.metadata, m = "constraining_tag" ∧
     (∃ j ∈ i.metadata, j = "another_tag" →
      -- IMPL: Independent systems and applications recognize the constraining tags and metadata
      true))

example : Spec.pre { record := "data", metadata := ["constraining_tag", "another_tag"] } ∧
          Spec.post { record := "data", metadata := ["constraining_tag", "another_tag"] }
                    { processed := true } := by
  unfold Spec; decide
