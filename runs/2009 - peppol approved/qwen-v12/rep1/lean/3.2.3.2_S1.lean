import ContractForge
open ContractForge

-- 3.2.3.2/S1: Tagged records, information and data can be processed by independent systems and applications only if the constraining tags or metadata are recognized by the different processing parties.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  tags : List String
  data : String
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tags ≠ []
  post := fun i o => o.processed = true ↔
    (∃ tag ∈ i.tags, tag ∈ i.data)

example : Spec.pre { tags := ["type", "version"], data := "type:document;version:1.0" } ∧
          Spec.post { tags := ["type", "version"], data := "type:document;version:1.0" }
                    { processed := true } := by
  unfold Spec; decide
