import ContractForge
open ContractForge

-- 3.18.2/R30: REQ-30: File formats only specify a low-level layout of stored data
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  format : String
  data   : List String
  deriving DecidableEq, Repr

structure Output where
  format : String
  data   : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.format ≠ ""
  post := fun i o => i.format = o.format ∧ i.data = o.data

example : Spec.pre { format := "csv", data := ["name", "value"] } ∧
          Spec.post { format := "csv", data := ["name", "value"] }
                    { format := "csv", data := ["name", "value"] } := by
  unfold Spec; decide
