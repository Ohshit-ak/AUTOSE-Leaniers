import ContractForge
open ContractForge

-- 3.18.2/R30: REQ-30: File formats only specify a low-level layout of stored data
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  dataFormat : String
  deriving DecidableEq, Repr

structure Output where
  lowLevelLayout : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dataFormat ≠ ""
  post := fun i o => o.lowLevelLayout = i.dataFormat

example : Spec.pre { dataFormat := "binary" } ∧
          Spec.post { dataFormat := "binary" } { lowLevelLayout := "binary" } := by
  unfold Spec; decide
