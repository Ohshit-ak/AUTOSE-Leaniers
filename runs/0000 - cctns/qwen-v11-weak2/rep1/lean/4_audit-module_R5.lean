import ContractForge
open ContractForge

-- 4/audit-module/R5: The System must be able to export audit trails for specified cases (without affecting the audit trail stored by the System). This functionality can be used by external auditors who wish to examine or analyse system activity.
-- compiles: True · rejects_bad_example: True · checked: True

structure AuditCase where
  caseId : Nat
  description : String
  deriving DecidableEq, Repr

structure AuditRecord where
  timestamp : Nat
  caseId : Nat
  event : String
  details : String
  deriving DecidableEq, Repr

structure Input where
  caseIds : List Nat
  auditRecords : List AuditRecord
  deriving DecidableEq, Repr

structure Output where
  exportedRecords : List AuditRecord
  remainingRecords : List AuditRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.caseIds.Nodup
  post := fun i o => 
    (∀ r ∈ i.auditRecords, r.caseId ∈ i.caseIds → r ∈ o.exportedRecords) ∧
    (o.exportedRecords.length = i.caseIds.length) ∧
    (o.remainingRecords = i.auditRecords.filter (fun r => ¬r.caseId ∈ i.caseIds)) ∧
    (o.exportedRecords.length + o.remainingRecords.length = i.auditRecords.length)

example : Spec.pre { caseIds := [1, 3], auditRecords := [{ timestamp := 100, caseId := 1, event := "login", details := "user1" },
                                                          { timestamp := 101, caseId := 2, event := "logout", details := "user1" },
                                                          { timestamp := 102, caseId := 3, event := "login", details := "user2" }] } ∧
          Spec.post { caseIds := [1, 3], auditRecords := [{ timestamp := 100, caseId := 1, event := "login", details := "user1" },
                                                          { timestamp := 101, caseId := 2, event := "logout", details := "user1" },
                                                          { timestamp := 102, caseId := 3, event := "login", details := "user2" }] }
                    { exportedRecords := [{ timestamp := 100, caseId := 1, event := "login", details := "user1" },
                                          { timestamp := 102, caseId := 3, event := "login", details := "user2" }],
                      remainingRecords := [{ timestamp := 101, caseId := 2, event := "logout", details := "user1" }] } := by
  unfold Spec; decide
