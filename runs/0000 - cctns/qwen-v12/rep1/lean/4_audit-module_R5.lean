import ContractForge
open ContractForge

-- 4/audit-module/R5: The System must be able to export audit trails for specified cases (without affecting the audit trail stored by the System). This functionality can be used by external auditors who wish to examine or analyse system activity.
-- compiles: True · rejects_bad_example: None · checked: True

structure AuditCase where
  caseId : Nat
  description : String
  deriving DecidableEq, Repr

structure Input where
  cases : List AuditCase
  deriving DecidableEq, Repr

structure Output where
  exportedCases : List AuditCase
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.Nodup
  post := fun i o => o.exportedCases.length = i.cases.length ∧
                     (∀ c ∈ o.exportedCases, ∃ ic ∈ i.cases, c.caseId = ic.caseId ∧ c.description = ic.description) ∧
                     o.exportedCases.Nodup

example : Spec.pre { cases := [{ caseId := 1, description := "Case 1" },
                                { caseId := 2, description := "Case 2" }] } ∧
          Spec.post { cases := [{ caseId := 1, description := "Case 1" },
                                 { caseId := 2, description := "Case 2" }] }
                    { exportedCases := [{ caseId := 1, description := "Case 1" },
                                        { caseId := 2, description := "Case 2" }] } := by
  unfold Spec; decide
