import ContractForge
open ContractForge

-- 4/access-module/R10: Any access to cases, and all other activities involving the cases and related documents or data should also need to be stored in the audit trail to ensure legal admissibility and to assist in data recovery.
-- compiles: False · rejects_bad_example: None · checked: False

structure Case where
  id : Nat
  title : String
  status : String
  deriving DecidableEq, Repr

structure AuditEntry where
  timestamp : Nat
  action : String
  details : String
  deriving DecidableEq, Repr

structure Input where
  cases : List Case
  action : String
  details : String
  deriving DecidableEq, Repr

structure Output where
  cases : List Case
  auditEntries : List AuditEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.action ≠ ""
  post := fun i o => o.cases = i.cases ∧
                     o.auditEntries.length = i.cases.length + 1 ∧
                     o.auditEntries.last.action = i.action ∧
                     o.auditEntries.last.details = i.details

example : Spec.pre { cases := [{ id := 1, title := "Case 1", status := "Open" }],
                     action := "Update status", details := "Status changed to Closed" } ∧
          Spec.post { cases := [{ id := 1, title := "Case 1", status := "Open" }],
                      action := "Update status", details := "Status changed to Closed" }
                    { cases := [{ id := 1, title := "Case 1", status := "Open" }],
                      auditEntries := [{ timestamp := 123456, action := "Update status",
                                        details := "Status changed to Closed" }] } := by
  unfold Spec; decide
