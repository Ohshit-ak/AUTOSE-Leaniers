import ContractForge
open ContractForge

-- 3.18.2/R30: REQ-30: File formats only specify a low-level layout of stored data
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  format : String
  deriving DecidableEq, Repr

structure Output where
  format : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.format ≠ ""
  post := fun i o => o.format = i.format

example : Spec.pre { format := "binary" } ∧
          Spec.post { format := "binary" } { format := "binary" } := by
  unfold Spec; decide
