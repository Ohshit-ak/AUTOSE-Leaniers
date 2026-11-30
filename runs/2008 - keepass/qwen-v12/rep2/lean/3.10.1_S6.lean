import ContractForge
open ContractForge

-- 3.10.1/S6: In fact an entry can be added with no fields at all.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  deriving DecidableEq, Repr

structure Output where
  description : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.description = ""

example : Spec.pre {} ∧ Spec.post {} { description := "" } := by
  unfold Spec; decide
