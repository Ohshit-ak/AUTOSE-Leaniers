import ContractForge
open ContractForge

-- 4/audit-module/R5: The System must be able to export audit trails for specified cases (without affecting the audit trail stored by the System). This functionality can be used by external auditors who wish to examine or analyse system activity.

-- L0 spec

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
                     o.exportedCases = i.cases

example : Spec.pre { cases := [{ caseId := 1, description := "Case 1" },
                                { caseId := 2, description := "Case 2" }] } ∧
          Spec.post { cases := [{ caseId := 1, description := "Case 1" },
                                 { caseId := 2, description := "Case 2" }] }
                    { exportedCases := [{ caseId := 1, description := "Case 1" },
                                        { caseId := 2, description := "Case 2" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { exportedCases := x.cases }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
