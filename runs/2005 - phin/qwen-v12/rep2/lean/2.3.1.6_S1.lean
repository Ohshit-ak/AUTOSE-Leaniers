import ContractForge
open ContractForge

-- 2.3.1.6/S1: Systems supporting OM should track the changes made to the status of case records as a result of changes in the case definition.
-- compiles: True · rejects_bad_example: True · checked: True

structure CaseRecord where
  status : String
  changes : List String
  deriving DecidableEq, Repr

structure Input where
  status  : String
  changes : List String
  deriving DecidableEq, Repr

structure Output where
  status  : String
  changes : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.status ≠ ""
  post := fun i o => o.status = i.status ∧
                     o.changes = i.changes ++ [i.status]

example : Spec.pre { status := "open", changes := ["closed"] } ∧
          Spec.post { status := "open", changes := ["closed"] }
                    { status := "open", changes := ["closed", "open"] } := by
  unfold Spec; decide
