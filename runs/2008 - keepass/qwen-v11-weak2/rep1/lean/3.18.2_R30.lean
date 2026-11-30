import ContractForge
open ContractForge

-- 3.18.2/R30: REQ-30: File formats only specify a low-level layout of stored data
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  data : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.data = i.data

example : Spec.pre { data := "recorded data" } ∧
          Spec.post { data := "recorded data" } { data := "recorded data" } := by
  unfold Spec; decide
