import ContractForge
open ContractForge

-- 2.3.1.5/S1: Systems supporting OM should provide a manual or automatic means of updating the status of case records as the case definition changes.
-- compiles: True · rejects_bad_example: True · checked: True

structure CaseRecord where
  status : String
  reason : String
  deriving DecidableEq, Repr

structure Input where
  records : List CaseRecord
  newStatus : String
  reason : String
  deriving DecidableEq, Repr

structure Output where
  records : List CaseRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.records.Nodup
  post := fun i o =>
    o.records = i.records.map (fun cr => { cr with status := i.newStatus, reason := i.reason })

example : Spec.pre { records := [{ status := "initial", reason := "" }],
                     newStatus := "investigated", reason := "additional information" } ∧
          Spec.post { records := [{ status := "initial", reason := "" }],
                      newStatus := "investigated", reason := "additional information" }
                    { records := [{ status := "investigated", reason := "additional information" }] } := by
  unfold Spec; decide
