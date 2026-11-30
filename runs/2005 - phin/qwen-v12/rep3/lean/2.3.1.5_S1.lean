import ContractForge
open ContractForge

-- 2.3.1.5/S1: Systems supporting OM should provide a manual or automatic means of updating the status of case records as the case definition changes.
-- compiles: False · rejects_bad_example: None · checked: False

structure CaseRecord where
  status : String
  notes  : String
  deriving DecidableEq, Repr

structure Input where
  records : List CaseRecord
  newStatus : String
  deriving DecidableEq, Repr

structure Output where
  updatedRecords : List CaseRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.records.Nodup
  post := fun i o => o.updatedRecords = i.records.map (fun cr => 
    if cr.status = i.newStatus then 
      { cr with status := i.newStatus, notes := cr.notes ++ " Status updated manually." }
    else 
      cr)

example : Spec.pre { records := [{ status := "active", notes := "Initial case." },
                                 { status := "closed", notes := "Resolved case." }],
                    newStatus := "active" } ∧
          Spec.post { records := [{ status := "active", notes := "Initial case." },
                                  { status := "closed", notes := "Resolved case." }],
                      newStatus := "active" }
                    { updatedRecords := [{ status := "active", notes := "Initial case. Status updated manually." },
                                         { status := "closed", notes := "Resolved case." }] } := by
  unfold Spec; decide
