import ContractForge
open ContractForge

-- 3.10.1/S6: In fact an entry can be added with no fields at all.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  fields : List String
  deriving DecidableEq, Repr

structure Output where
  added : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => (o.added = true ↔ i.fields ≠ [])

example : Spec.pre { fields := [] } ∧
          Spec.post { fields := [] } { added := false } := by
  unfold Spec; decide
