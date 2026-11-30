import ContractForge
open ContractForge

-- L1 architecture of CaseSys (generated; statements by the harness)

-- locked context sha 8b4d415afe07; chain: Case → User

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_3_registration_s1
-- 3/registration/S1
structure Complaint where
  complaintID : Nat
  description : String
  evidence    : List String
  status     : String
  deriving DecidableEq, Repr

structure Input where
  citizenID : Nat
  complaint  : Complaint
  evidence   : List String
  deriving DecidableEq, Repr

structure Output where
  accepted  : Bool
  complaintID : Nat
  status     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.citizenID ≠ 0 ∧ i.complaint.description ≠ "" ∧ i.evidence.Nodup
  post := fun i o =>
    (o.accepted = true ↔
      i.complaint.status = "New" ∧
      i.evidence.all (fun e => e ∈ i.complaint.evidence)) ∧
    (o.complaintID = i.complaint.complaintID ∧
     o.status = "New" ↔ o.accepted = true) ∧
    (o.accepted = false →
      o.complaintID = i.complaint.complaintID ∧
      o.status = "Rejected" ∧
      i.evidence.all (fun e => e ∉ i.complaint.evidence))
end L0_3_registration_s1

namespace L0_4_r2
-- 4/R2
structure Alert where
  user    : String
  action  : String
  message : String
  deriving DecidableEq, Repr

structure Input where
  user    : String
  action  : String
  message : String
  alert   : Alert
  deriving DecidableEq, Repr

structure Output where
  user    : String
  action  : String
  message : String
  alert   : Alert
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ "" ∧ i.action ≠ "" ∧ i.message ≠ ""
  post := fun i o => (o.user = i.user ∧ o.action = i.action ∧ o.message = i.message) ∧
                     (o.alert = i.alert → o.alert.message = i.alert.message) ∧
                     (o.alert.message ≠ i.alert.message → o.alert = i.alert)
end L0_4_r2

namespace L0_4_access_module_r10
-- 4/access-module/R10
structure Case where
  id       : Nat
  title    : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  cases    : List Case
  activity : String
  deriving DecidableEq, Repr

structure Output where
  cases    : List Case
  activity : String
  audit    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.activity ≠ ""
  post := fun i o => o.cases = i.cases ∧
                     o.activity = i.activity ∧
                     (o.audit = i.activity →
                      o.cases.Nodup ∧
                      ∀ c ∈ o.cases, c.status = "active" ∨ c.status = "closed")
end L0_4_access_module_r10

namespace L0_4_access_module_r6
-- 4/access-module/R6
structure SecurityAttribute where
  user : String
  privilege : String
  password : String
  deriving DecidableEq, Repr

structure Input where
  user : String
  privilege : String
  password : String
  isSuperUser : Bool
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isSuperUser
  post := fun i o => o.success ↔
    (i.isSuperUser = true ∧
     (i.privilege = "change_security_attributes" ∨
      i.privilege = "super_user"))
end L0_4_access_module_r6

namespace L0_4_audit_module_r5
-- 4/audit-module/R5
structure AuditCase where
  caseId : Nat
  description : String
  deriving DecidableEq, Repr

structure AuditRecord where
  timestamp : Nat
  caseId : Nat
  event : String
  deriving DecidableEq, Repr

structure Input where
  cases : List AuditCase
  deriving DecidableEq, Repr

structure Output where
  exportedRecords : List AuditRecord
  remainingRecords : List AuditRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.Nodup
  post := fun i o => 
    o.exportedRecords.length + o.remainingRecords.length = i.cases.length ∧
    ∀ cr ∈ o.exportedRecords, ∃ ac ∈ i.cases, cr.caseId = ac.caseId ∧
    (o.exportedRecords = [] ↔ o.remainingRecords = i.cases.map (fun ac => { timestamp := 0, caseId := ac.caseId, event := "" })) ∧
    (o.remainingRecords = [] ↔ o.exportedRecords = i.cases.map (fun ac => { timestamp := 0, caseId := ac.caseId, event := "" }))
end L0_4_audit_module_r5

namespace L0_4_audit_module_r6
-- 4/audit-module/R6
structure Input where
  user    : String
  caseId  : Nat
  access  : Bool
  deriving DecidableEq, Repr

structure Output where
  user    : String
  caseId  : Nat
  access  : Bool
  violation : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.access = false
  post := fun i o => (o.violation = true ↔ i.access = false) ∧
                     (o.violation = false → o.access = i.access)
end L0_4_audit_module_r6

namespace L0_4_performance_and_scalability_r4
-- 4/performance-and-scalability/R4
structure Input where
  cases : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  caseId        : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.Nodup
  post := fun i o => o.elapsedMicros ≤ 20000000 ∧
                     (o.caseId = i.cases.getLastD "C0" ∧
                      o.elapsedMicros > 0)
end L0_4_performance_and_scalability_r4

/-- Messages of CaseSys: a request to and a response from each operation. -/
inductive CaseSysMsg where
  | req_3_registration_s1 (i : L0_3_registration_s1.Input)
  | res_3_registration_s1 (o : L0_3_registration_s1.Output)
  | req_4_r2 (i : L0_4_r2.Input)
  | res_4_r2 (o : L0_4_r2.Output)
  | req_4_access_module_r10 (i : L0_4_access_module_r10.Input)
  | res_4_access_module_r10 (o : L0_4_access_module_r10.Output)
  | req_4_access_module_r6 (i : L0_4_access_module_r6.Input)
  | res_4_access_module_r6 (o : L0_4_access_module_r6.Output)
  | req_4_audit_module_r5 (i : L0_4_audit_module_r5.Input)
  | res_4_audit_module_r5 (o : L0_4_audit_module_r5.Output)
  | req_4_audit_module_r6 (i : L0_4_audit_module_r6.Input)
  | res_4_audit_module_r6 (o : L0_4_audit_module_r6.Output)
  | req_4_performance_and_scalability_r4 (i : L0_4_performance_and_scalability_r4.Input)
  | res_4_performance_and_scalability_r4 (o : L0_4_performance_and_scalability_r4.Output)

/-- The system spec of CaseSys: every L0 spec of the group, one case per operation. -/
def CaseSysSystemSpec : Contract CaseSysMsg CaseSysMsg where
  pre := fun m => match m with
    | .req_3_registration_s1 i => L0_3_registration_s1.Spec.pre i
    | .req_4_r2 i => L0_4_r2.Spec.pre i
    | .req_4_access_module_r10 i => L0_4_access_module_r10.Spec.pre i
    | .req_4_access_module_r6 i => L0_4_access_module_r6.Spec.pre i
    | .req_4_audit_module_r5 i => L0_4_audit_module_r5.Spec.pre i
    | .req_4_audit_module_r6 i => L0_4_audit_module_r6.Spec.pre i
    | .req_4_performance_and_scalability_r4 i => L0_4_performance_and_scalability_r4.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_3_registration_s1 i => ∃ o, m' = .res_3_registration_s1 o ∧ L0_3_registration_s1.Spec.post i o
    | .req_4_r2 i => ∃ o, m' = .res_4_r2 o ∧ L0_4_r2.Spec.post i o
    | .req_4_access_module_r10 i => ∃ o, m' = .res_4_access_module_r10 o ∧ L0_4_access_module_r10.Spec.post i o
    | .req_4_access_module_r6 i => ∃ o, m' = .res_4_access_module_r6 o ∧ L0_4_access_module_r6.Spec.post i o
    | .req_4_audit_module_r5 i => ∃ o, m' = .res_4_audit_module_r5 o ∧ L0_4_audit_module_r5.Spec.post i o
    | .req_4_audit_module_r6 i => ∃ o, m' = .res_4_audit_module_r6 o ∧ L0_4_audit_module_r6.Spec.post i o
    | .req_4_performance_and_scalability_r4 i => ∃ o, m' = .res_4_performance_and_scalability_r4 o ∧ L0_4_performance_and_scalability_r4.Spec.post i o
    | _ => False

-- ===== component Case =====

def Case_pre_3_registration_s1 (i : L0_3_registration_s1.Input) : Prop := i.citizenID ≠ 0 ∧ i.complaint.description ≠ "" ∧ i.evidence.Nodup
def Case_post_3_registration_s1 (i : L0_3_registration_s1.Input) (o : L0_3_registration_s1.Output) : Prop := 
  (o.accepted = true ↔
    i.complaint.status = "New" ∧
    i.evidence.all (fun e => e ∈ i.complaint.evidence)) ∧
  (o.complaintID = i.complaint.complaintID ∧
   o.status = "New" ↔ o.accepted = true) ∧
  (o.accepted = false →
    o.complaintID = i.complaint.complaintID ∧
    o.status = "Rejected" ∧
    i.evidence.all (fun e => e ∉ i.complaint.evidence))

def Case_pre_4_access_module_r10 (i : L0_4_access_module_r10.Input) : Prop := i.activity ≠ ""
def Case_post_4_access_module_r10 (i : L0_4_access_module_r10.Input) (o : L0_4_access_module_r10.Output) : Prop := 
  o.cases = i.cases ∧
  o.activity = i.activity ∧
  (o.audit = i.activity →
   o.cases.Nodup ∧
   ∀ c ∈ o.cases, c.status = "active" ∨ c.status = "closed")

def Case_pre_4_audit_module_r5 (i : L0_4_audit_module_r5.Input) : Prop := i.cases.Nodup
def Case_post_4_audit_module_r5 (i : L0_4_audit_module_r5.Input) (o : L0_4_audit_module_r5.Output) : Prop := 
  o.exportedRecords.length + o.remainingRecords.length = i.cases.length ∧
  ∀ cr ∈ o.exportedRecords, ∃ ac ∈ i.cases, cr.caseId = ac.caseId ∧
  (o.exportedRecords = [] ↔ o.remainingRecords = i.cases.map (fun ac => { timestamp := 0, caseId := ac.caseId, event := "" })) ∧
  (o.remainingRecords = [] ↔ o.exportedRecords = i.cases.map (fun ac => { timestamp := 0, caseId := ac.caseId, event := "" }))

def Case_pre_4_performance_and_scalability_r4 (i : L0_4_performance_and_scalability_r4.Input) : Prop := i.cases.Nodup
def Case_post_4_performance_and_scalability_r4 (i : L0_4_performance_and_scalability_r4.Input) (o : L0_4_performance_and_scalability_r4.Output) : Prop := o.elapsedMicros ≤ 20000000 ∧ (o.caseId = i.cases.getLastD "C0" ∧ o.elapsedMicros > 0)

/-- Component Case: owns 3/registration/S1, 4/access-module/R10, 4/audit-module/R5, 4/performance-and-scalability/R4. -/
def CaseContract : Contract CaseSysMsg CaseSysMsg where
  pre := fun m => match m with
    | .req_3_registration_s1 i => Case_pre_3_registration_s1 i
    | .req_4_r2 i => L0_4_r2.Spec.pre i
    | .req_4_access_module_r10 i => Case_pre_4_access_module_r10 i
    | .req_4_access_module_r6 i => L0_4_access_module_r6.Spec.pre i
    | .req_4_audit_module_r5 i => Case_pre_4_audit_module_r5 i
    | .req_4_audit_module_r6 i => L0_4_audit_module_r6.Spec.pre i
    | .req_4_performance_and_scalability_r4 i => Case_pre_4_performance_and_scalability_r4 i
    | _ => True
  post := fun m m' => match m with
    | .req_3_registration_s1 i => ∃ o, m' = .res_3_registration_s1 o ∧ Case_post_3_registration_s1 i o
    | .req_4_access_module_r10 i => ∃ o, m' = .res_4_access_module_r10 o ∧ Case_post_4_access_module_r10 i o
    | .req_4_audit_module_r5 i => ∃ o, m' = .res_4_audit_module_r5 o ∧ Case_post_4_audit_module_r5 i o
    | .req_4_performance_and_scalability_r4 i => ∃ o, m' = .res_4_performance_and_scalability_r4 o ∧ Case_post_4_performance_and_scalability_r4 i o
    | _ => m' = m

theorem trace_pre_Case_3_registration_s1 : ∀ i : L0_3_registration_s1.Input, L0_3_registration_s1.Spec.pre i → Case_pre_3_registration_s1 i := by
  intros
  first
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; done)
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; omega)
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; decide)
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; grind)
  | (unfold Case_pre_3_registration_s1 Case_post_3_registration_s1 at *; simp_all; done)
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4])

theorem trace_post_Case_3_registration_s1 : ∀ (i : L0_3_registration_s1.Input) (o : L0_3_registration_s1.Output), L0_3_registration_s1.Spec.pre i → Case_post_3_registration_s1 i o → L0_3_registration_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; done)
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; omega)
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; decide)
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; grind)
  | (unfold Case_pre_3_registration_s1 Case_post_3_registration_s1 at *; simp_all; done)
  | (simp_all [Case_pre_3_registration_s1, Case_post_3_registration_s1, L0_3_registration_s1.Spec, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4])

theorem trace_pre_Case_4_access_module_r10 : ∀ i : L0_4_access_module_r10.Input, L0_4_access_module_r10.Spec.pre i → Case_pre_4_access_module_r10 i := by
  intros
  first
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; done)
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; omega)
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; decide)
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; grind)
  | (unfold Case_pre_4_access_module_r10 Case_post_4_access_module_r10 at *; simp_all; done)
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4])

theorem trace_post_Case_4_access_module_r10 : ∀ (i : L0_4_access_module_r10.Input) (o : L0_4_access_module_r10.Output), L0_4_access_module_r10.Spec.pre i → Case_post_4_access_module_r10 i o → L0_4_access_module_r10.Spec.post i o := by
  intros
  first
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; done)
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; omega)
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; decide)
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; grind)
  | (unfold Case_pre_4_access_module_r10 Case_post_4_access_module_r10 at *; simp_all; done)
  | (simp_all [Case_pre_4_access_module_r10, Case_post_4_access_module_r10, L0_4_access_module_r10.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4])

theorem trace_pre_Case_4_audit_module_r5 : ∀ i : L0_4_audit_module_r5.Input, L0_4_audit_module_r5.Spec.pre i → Case_pre_4_audit_module_r5 i := by
  intros
  first
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; done)
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; omega)
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; decide)
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; grind)
  | (unfold Case_pre_4_audit_module_r5 Case_post_4_audit_module_r5 at *; simp_all; done)
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4])

theorem trace_post_Case_4_audit_module_r5 : ∀ (i : L0_4_audit_module_r5.Input) (o : L0_4_audit_module_r5.Output), L0_4_audit_module_r5.Spec.pre i → Case_post_4_audit_module_r5 i o → L0_4_audit_module_r5.Spec.post i o := by
  intros
  first
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; done)
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; omega)
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; decide)
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4]; grind)
  | (unfold Case_pre_4_audit_module_r5 Case_post_4_audit_module_r5 at *; simp_all; done)
  | (simp_all [Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5, L0_4_audit_module_r5.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4])

theorem trace_pre_Case_4_performance_and_scalability_r4 : ∀ i : L0_4_performance_and_scalability_r4.Input, L0_4_performance_and_scalability_r4.Spec.pre i → Case_pre_4_performance_and_scalability_r4 i := by
  intros
  first
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5]; done)
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5]; omega)
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5]; decide)
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5]; grind)
  | (unfold Case_pre_4_performance_and_scalability_r4 Case_post_4_performance_and_scalability_r4 at *; simp_all; done)
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5])

theorem trace_post_Case_4_performance_and_scalability_r4 : ∀ (i : L0_4_performance_and_scalability_r4.Input) (o : L0_4_performance_and_scalability_r4.Output), L0_4_performance_and_scalability_r4.Spec.pre i → Case_post_4_performance_and_scalability_r4 i o → L0_4_performance_and_scalability_r4.Spec.post i o := by
  intros
  first
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5]; done)
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5]; omega)
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5]; decide)
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5]; grind)
  | (unfold Case_pre_4_performance_and_scalability_r4 Case_post_4_performance_and_scalability_r4 at *; simp_all; done)
  | (simp_all [Case_pre_4_performance_and_scalability_r4, Case_post_4_performance_and_scalability_r4, L0_4_performance_and_scalability_r4.Spec, Case_pre_3_registration_s1, Case_post_3_registration_s1, Case_pre_4_access_module_r10, Case_post_4_access_module_r10, Case_pre_4_audit_module_r5, Case_post_4_audit_module_r5])

-- ===== component User =====

def User_pre_4_r2 (i : L0_4_r2.Input) : Prop := i.user ≠ "" ∧ i.action ≠ "" ∧ i.message ≠ ""
def User_post_4_r2 (i : L0_4_r2.Input) (o : L0_4_r2.Output) : Prop := 
  (o.user = i.user ∧ o.action = i.action ∧ o.message = i.message) ∧
  (o.alert = i.alert → o.alert.message = i.alert.message) ∧
  (o.alert.message ≠ i.alert.message → o.alert = i.alert)

def User_pre_4_access_module_r6 (i : L0_4_access_module_r6.Input) : Prop := i.isSuperUser
def User_post_4_access_module_r6 (i : L0_4_access_module_r6.Input) (o : L0_4_access_module_r6.Output) : Prop := o.success ↔ (i.isSuperUser = true ∧ (i.privilege = "change_security_attributes" ∨ i.privilege = "super_user"))

def User_pre_4_audit_module_r6 (i : L0_4_audit_module_r6.Input) : Prop := i.access = false
def User_post_4_audit_module_r6 (i : L0_4_audit_module_r6.Input) (o : L0_4_audit_module_r6.Output) : Prop := 
  (o.violation = true ↔ i.access = false) ∧
  (o.violation = false → o.access = i.access)

/-- Component User: owns 4/R2, 4/access-module/R6, 4/audit-module/R6. -/
def UserContract : Contract CaseSysMsg CaseSysMsg where
  pre := fun m => match m with
    | .req_3_registration_s1 i => L0_3_registration_s1.Spec.pre i
    | .req_4_r2 i => User_pre_4_r2 i
    | .req_4_access_module_r10 i => L0_4_access_module_r10.Spec.pre i
    | .req_4_access_module_r6 i => User_pre_4_access_module_r6 i
    | .req_4_audit_module_r5 i => L0_4_audit_module_r5.Spec.pre i
    | .req_4_audit_module_r6 i => User_pre_4_audit_module_r6 i
    | .req_4_performance_and_scalability_r4 i => L0_4_performance_and_scalability_r4.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_4_r2 i => ∃ o, m' = .res_4_r2 o ∧ User_post_4_r2 i o
    | .req_4_access_module_r6 i => ∃ o, m' = .res_4_access_module_r6 o ∧ User_post_4_access_module_r6 i o
    | .req_4_audit_module_r6 i => ∃ o, m' = .res_4_audit_module_r6 o ∧ User_post_4_audit_module_r6 i o
    | _ => m' = m

theorem trace_pre_User_4_r2 : ∀ i : L0_4_r2.Input, L0_4_r2.Spec.pre i → User_pre_4_r2 i := by
  intros
  first
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; done)
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; omega)
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; decide)
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; grind)
  | (unfold User_pre_4_r2 User_post_4_r2 at *; simp_all; done)
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6])

theorem trace_post_User_4_r2 : ∀ (i : L0_4_r2.Input) (o : L0_4_r2.Output), L0_4_r2.Spec.pre i → User_post_4_r2 i o → L0_4_r2.Spec.post i o := by
  intros
  first
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; done)
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; omega)
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; decide)
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; grind)
  | (unfold User_pre_4_r2 User_post_4_r2 at *; simp_all; done)
  | (simp_all [User_pre_4_r2, User_post_4_r2, L0_4_r2.Spec, User_pre_4_access_module_r6, User_post_4_access_module_r6, User_pre_4_audit_module_r6, User_post_4_audit_module_r6])

theorem trace_pre_User_4_access_module_r6 : ∀ i : L0_4_access_module_r6.Input, L0_4_access_module_r6.Spec.pre i → User_pre_4_access_module_r6 i := by
  intros
  first
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; done)
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; omega)
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; decide)
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; grind)
  | (unfold User_pre_4_access_module_r6 User_post_4_access_module_r6 at *; simp_all; done)
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6])

theorem trace_post_User_4_access_module_r6 : ∀ (i : L0_4_access_module_r6.Input) (o : L0_4_access_module_r6.Output), L0_4_access_module_r6.Spec.pre i → User_post_4_access_module_r6 i o → L0_4_access_module_r6.Spec.post i o := by
  intros
  first
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; done)
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; omega)
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; decide)
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6]; grind)
  | (unfold User_pre_4_access_module_r6 User_post_4_access_module_r6 at *; simp_all; done)
  | (simp_all [User_pre_4_access_module_r6, User_post_4_access_module_r6, L0_4_access_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_audit_module_r6, User_post_4_audit_module_r6])

theorem trace_pre_User_4_audit_module_r6 : ∀ i : L0_4_audit_module_r6.Input, L0_4_audit_module_r6.Spec.pre i → User_pre_4_audit_module_r6 i := by
  intros
  first
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6]; done)
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6]; omega)
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6]; decide)
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6]; grind)
  | (unfold User_pre_4_audit_module_r6 User_post_4_audit_module_r6 at *; simp_all; done)
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6])

theorem trace_post_User_4_audit_module_r6 : ∀ (i : L0_4_audit_module_r6.Input) (o : L0_4_audit_module_r6.Output), L0_4_audit_module_r6.Spec.pre i → User_post_4_audit_module_r6 i o → L0_4_audit_module_r6.Spec.post i o := by
  intros
  first
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6]; done)
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6]; omega)
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6]; decide)
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6]; grind)
  | (unfold User_pre_4_audit_module_r6 User_post_4_audit_module_r6 at *; simp_all; done)
  | (simp_all [User_pre_4_audit_module_r6, User_post_4_audit_module_r6, L0_4_audit_module_r6.Spec, User_pre_4_r2, User_post_4_r2, User_pre_4_access_module_r6, User_post_4_access_module_r6])

theorem po1_Case_User : Contract.Compatible CaseContract UserContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_registration_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_registration_s1 o => cases hpost; exact trivial
  | req_4_r2 i => cases hpost; exact trace_pre_User_4_r2 i hpre
  | res_4_r2 o => cases hpost; exact trivial
  | req_4_access_module_r10 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_access_module_r10 o => cases hpost; exact trivial
  | req_4_access_module_r6 i => cases hpost; exact trace_pre_User_4_access_module_r6 i hpre
  | res_4_access_module_r6 o => cases hpost; exact trivial
  | req_4_audit_module_r5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_audit_module_r5 o => cases hpost; exact trivial
  | req_4_audit_module_r6 i => cases hpost; exact trace_pre_User_4_audit_module_r6 i hpre
  | res_4_audit_module_r6 o => cases hpost; exact trivial
  | req_4_performance_and_scalability_r4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_performance_and_scalability_r4 o => cases hpost; exact trivial

theorem po2_CaseSys : Contract.Refines ((CaseContract).seq UserContract) CaseSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_3_registration_s1 i => exact trace_pre_Case_3_registration_s1 i h
    | res_3_registration_s1 o => cases h
    | req_4_r2 i => exact h
    | res_4_r2 o => cases h
    | req_4_access_module_r10 i => exact trace_pre_Case_4_access_module_r10 i h
    | res_4_access_module_r10 o => cases h
    | req_4_access_module_r6 i => exact h
    | res_4_access_module_r6 o => cases h
    | req_4_audit_module_r5 i => exact trace_pre_Case_4_audit_module_r5 i h
    | res_4_audit_module_r5 o => cases h
    | req_4_audit_module_r6 i => exact h
    | res_4_audit_module_r6 o => cases h
    | req_4_performance_and_scalability_r4 i => exact trace_pre_Case_4_performance_and_scalability_r4 i h
    | res_4_performance_and_scalability_r4 o => cases h
  · intro m z hpre h
    obtain ⟨y1, h1, h2⟩ := h
    cases m with
    | req_3_registration_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Case_3_registration_s1 i o hpre h1⟩
    | res_3_registration_s1 o => cases hpre
    | req_4_r2 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_User_4_r2 i o hpre h2⟩
    | res_4_r2 o => cases hpre
    | req_4_access_module_r10 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Case_4_access_module_r10 i o hpre h1⟩
    | res_4_access_module_r10 o => cases hpre
    | req_4_access_module_r6 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_User_4_access_module_r6 i o hpre h2⟩
    | res_4_access_module_r6 o => cases hpre
    | req_4_audit_module_r5 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Case_4_audit_module_r5 i o hpre h1⟩
    | res_4_audit_module_r5 o => cases hpre
    | req_4_audit_module_r6 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_User_4_audit_module_r6 i o hpre h2⟩
    | res_4_audit_module_r6 o => cases hpre
    | req_4_performance_and_scalability_r4 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Case_4_performance_and_scalability_r4 i o hpre h1⟩
    | res_4_performance_and_scalability_r4 o => cases hpre

theorem system_sound_CaseSys {f1 : CaseSysMsg → CaseSysMsg} {f2 : CaseSysMsg → CaseSysMsg}
    (h1 : CaseContract.Satisfies f1)
    (h2 : UserContract.Satisfies f2) :
    CaseSysSystemSpec.Satisfies (f2 ∘ f1) :=
  Contract.system_sound po1_Case_User po2_CaseSys h1 h2
