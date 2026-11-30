import ContractForge
open ContractForge

-- 2.3.1.6/S1: Systems supporting OM should track the changes made to the status of case records as a result of changes in the case definition.
-- compiles: True · rejects_bad_example: True · checked: True

structure CaseRecord where
  status : String
  changes : List String
  deriving DecidableEq, Repr

structure Input where
  status : String
  changes : List String
  deriving DecidableEq, Repr

structure Output where
  newStatus : String
  newChanges : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.status ≠ ""
  post := fun i o => o.newStatus = i.status ∧
                     o.newChanges = i.changes ++ [i.status] ∧
                     (o.newStatus ≠ i.status → o.newChanges.length = i.changes.length + 1)

example : Spec.pre { status := "active", changes := ["closed", "reopened"] } ∧
          Spec.post { status := "active", changes := ["closed", "reopened"] }
                     { newStatus := "active", newChanges := ["closed", "reopened", "active"] } := by
  unfold Spec; decide
