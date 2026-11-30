import ContractForge
open ContractForge

-- 4/audit-module/R5: The System must be able to export audit trails for specified cases (without affecting the audit trail stored by the System). This functionality can be used by external auditors who wish to examine or analyse system activity.
-- compiles: False · rejects_bad_example: None · checked: False

structure AuditCase where
  caseId : Nat
  description : String
  deriving DecidableEq, Repr

structure AuditTrail where
  caseId : Nat
  activity : String
  timestamp : Nat
  deriving DecidableEq, Repr

structure Input where
  cases : List AuditCase
  deriving DecidableEq, Repr

structure Output where
  exportedCases : List AuditCase
  exportedTrails : List AuditTrail
  remainingTrails : List AuditTrail
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.Nodup
  post := fun i o =>
    o.exportedCases.Nodup ∧
    o.exportedTrails.Nodup ∧
    o.remainingTrails.Nodup ∧
    o.exportedCases.length + o.exportedTrails.length + o.remainingTrails.length = i.cases.length ∧
    ∀ c ∈ o.exportedCases, ∃ t ∈ i.cases, c.caseId = t.caseId ∧
    ∀ t ∈ o.exportedTrails, ∃ c ∈ i.cases, t.caseId = c.caseId ∧
    ∀ t ∈ o.remainingTrails, ∃ c ∈ i.cases, t.caseId = c.caseId ∧
    ∀ c ∈ i.cases, (c.caseId ∈ o.exportedCases.caseId ∨ c.caseId ∈ o.remainingTrails.caseId) ∧
    ∀ t ∈ o.exportedTrails, ∃ c ∈ o.exportedCases, t.caseId = c.caseId ∧
    ∀ t ∈ o.remainingTrails, ∃ c ∈ o.exportedCases, t.caseId = c.caseId

example : Spec.pre { cases := [{ caseId := 1, description := "Case 1" },
                               { caseId := 2, description := "Case 2" }] } ∧
          Spec.post { cases := [{ caseId := 1, description := "Case 1" },
                                { caseId := 2, description := "Case 2" }] }
                    { exportedCases := [{ caseId := 1, description := "Case 1" }],
                      exportedTrails := [{ caseId := 1, activity := "Activity 1", timestamp := 100 }],
                      remainingTrails := [{ caseId := 2, activity := "Activity 2", timestamp := 200 }] } := by
  unfold Spec; decide
