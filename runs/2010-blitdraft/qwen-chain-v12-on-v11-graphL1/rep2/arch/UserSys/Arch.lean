import ContractForge
open ContractForge

-- L1 architecture of UserSys (generated; statements by the harness)

-- locked context sha 6d0f9a71dd3d; chain: Role → User

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_2_1_1_2_1_1_s1
-- 2.1.1.2.1.1/S1
structure Role where
  name : String
  deriving DecidableEq, Repr

structure User where
  username : String
  password : String
  roles    : List Role
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  roles    : List Role
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  user    : User
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.roles.Nodup
  post := fun i o => (o.success = true ↔
    ∃ r ∈ i.roles, r.name ≠ "" ∧
    o.user = { username := i.username, password := i.password, roles := i.roles })
end L0_2_1_1_2_1_1_s1

namespace L0_2_1_1_2_1_10_s1
-- 2.1.1.2.1.10/S1
structure Input where
  username : String
  deriving DecidableEq, Repr

structure Output where
  status  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ ""
  post := fun i o => o.status = "Active" ↔
    (i.username = "admin" → o.status = "Active") ∧
    (i.username ≠ "admin" → o.status = "Inactive")
end L0_2_1_1_2_1_10_s1

namespace L0_2_1_1_2_1_11_s1
-- 2.1.1.2.1.11/S1
structure Input where
  username : String
  password : String
  confirm  : Bool
  cancel   : Bool
  deriving DecidableEq, Repr

structure Output where
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ ""
  post := fun i o => (o.message = "User data saved successfully." ↔ i.confirm) ∧
                     (o.message = "Operation cancelled." ↔ i.cancel)
end L0_2_1_1_2_1_11_s1

namespace L0_2_1_1_2_1_7_s1
-- 2.1.1.2.1.7/S1
structure Role where
  name : String
  deriving DecidableEq, Repr

structure User where
  username : String
  roles    : List Role
  deriving DecidableEq, Repr

structure Input where
  templateUser : User
  additionalRoles : List Role
  deriving DecidableEq, Repr

structure Output where
  newUser : User
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.templateUser.username ≠ "" ∧ i.additionalRoles.Nodup
  post := fun i o => o.newUser.username = i.templateUser.username ∧
                     o.newUser.roles = i.templateUser.roles ++ i.additionalRoles
end L0_2_1_1_2_1_7_s1

namespace L0_2_1_1_2_1_8_s1
-- 2.1.1.2.1.8/S1
structure Role where
  name : String
  deriving DecidableEq, Repr

structure Division where
  id   : Nat
  name : String
  deriving DecidableEq, Repr

structure User where
  username : String
  roles    : List Role
  divisions : List Division
  deriving DecidableEq, Repr

structure Input where
  username : String
  roles    : List Role
  divisions : List Division
  deriving DecidableEq, Repr

structure Output where
  username : String
  roles    : List Role
  divisions : List Division
  saved    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.roles.Nodup ∧ i.divisions.Nodup
  post := fun i o => o.username = i.username ∧ o.roles = i.roles ∧
                     o.divisions = i.divisions ∧
                     o.saved = true
end L0_2_1_1_2_1_8_s1

namespace L0_2_1_1_2_1_9_s1
-- 2.1.1.2.1.9/S1
structure Input where
  displayName : String
  userName    : String
  userTables  : List String
  deriving DecidableEq, Repr

structure Output where
  exists_ : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.displayName ≠ "" ∨ i.userName ≠ ""
  post := fun i o => o.exists_ = true ↔
    (i.userTables.any (fun table => table.contains i.displayName) ∨
     i.userTables.any (fun table => table.contains i.userName))
end L0_2_1_1_2_1_9_s1

namespace L0_2_5_2_4_s1
-- 2.5.2.4/S1
structure Input where
  userRedirected : Bool
  errorPage      : String
  clientsEmail   : String
  deriving DecidableEq, Repr

structure Output where
  notificationSent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userRedirected = true ∧ i.errorPage = "xxx"
  post := fun i o => o.notificationSent = true ∧
                     (o.notificationSent = i.userRedirected ∧
                      (o.notificationSent = true ↔ i.userRedirected = true))
end L0_2_5_2_4_s1

namespace L0_2_6_3_4_s1
-- 2.6.3.4/S1
structure Input where
  buildNotes : String
  projectTeamEmails : List String
  deriving DecidableEq, Repr

structure Output where
  sentToProjectTeam : Bool
  buildNotes : String
  projectTeamEmails : List String
  deriving DecidableEq, Repr

-- IMPL: The release notes are sent via e-mail to the project team after each build.

def Spec : Contract Input Output where
  pre  := fun i => i.buildNotes ≠ "" ∧ i.projectTeamEmails.Nodup
  post := fun i o => o.sentToProjectTeam = true ∧
                     (o.buildNotes = i.buildNotes ∧
                      o.projectTeamEmails = i.projectTeamEmails)
end L0_2_6_3_4_s1

/-- Messages of UserSys: a request to and a response from each operation. -/
inductive UserSysMsg where
  | req_2_1_1_2_1_1_s1 (i : L0_2_1_1_2_1_1_s1.Input)
  | res_2_1_1_2_1_1_s1 (o : L0_2_1_1_2_1_1_s1.Output)
  | req_2_1_1_2_1_10_s1 (i : L0_2_1_1_2_1_10_s1.Input)
  | res_2_1_1_2_1_10_s1 (o : L0_2_1_1_2_1_10_s1.Output)
  | req_2_1_1_2_1_11_s1 (i : L0_2_1_1_2_1_11_s1.Input)
  | res_2_1_1_2_1_11_s1 (o : L0_2_1_1_2_1_11_s1.Output)
  | req_2_1_1_2_1_7_s1 (i : L0_2_1_1_2_1_7_s1.Input)
  | res_2_1_1_2_1_7_s1 (o : L0_2_1_1_2_1_7_s1.Output)
  | req_2_1_1_2_1_8_s1 (i : L0_2_1_1_2_1_8_s1.Input)
  | res_2_1_1_2_1_8_s1 (o : L0_2_1_1_2_1_8_s1.Output)
  | req_2_1_1_2_1_9_s1 (i : L0_2_1_1_2_1_9_s1.Input)
  | res_2_1_1_2_1_9_s1 (o : L0_2_1_1_2_1_9_s1.Output)
  | req_2_5_2_4_s1 (i : L0_2_5_2_4_s1.Input)
  | res_2_5_2_4_s1 (o : L0_2_5_2_4_s1.Output)
  | req_2_6_3_4_s1 (i : L0_2_6_3_4_s1.Input)
  | res_2_6_3_4_s1 (o : L0_2_6_3_4_s1.Output)

/-- The system spec of UserSys: every L0 spec of the group, one case per operation. -/
def UserSysSystemSpec : Contract UserSysMsg UserSysMsg where
  pre := fun m => match m with
    | .req_2_1_1_2_1_1_s1 i => L0_2_1_1_2_1_1_s1.Spec.pre i
    | .req_2_1_1_2_1_10_s1 i => L0_2_1_1_2_1_10_s1.Spec.pre i
    | .req_2_1_1_2_1_11_s1 i => L0_2_1_1_2_1_11_s1.Spec.pre i
    | .req_2_1_1_2_1_7_s1 i => L0_2_1_1_2_1_7_s1.Spec.pre i
    | .req_2_1_1_2_1_8_s1 i => L0_2_1_1_2_1_8_s1.Spec.pre i
    | .req_2_1_1_2_1_9_s1 i => L0_2_1_1_2_1_9_s1.Spec.pre i
    | .req_2_5_2_4_s1 i => L0_2_5_2_4_s1.Spec.pre i
    | .req_2_6_3_4_s1 i => L0_2_6_3_4_s1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_2_1_1_2_1_1_s1 i => ∃ o, m' = .res_2_1_1_2_1_1_s1 o ∧ L0_2_1_1_2_1_1_s1.Spec.post i o
    | .req_2_1_1_2_1_10_s1 i => ∃ o, m' = .res_2_1_1_2_1_10_s1 o ∧ L0_2_1_1_2_1_10_s1.Spec.post i o
    | .req_2_1_1_2_1_11_s1 i => ∃ o, m' = .res_2_1_1_2_1_11_s1 o ∧ L0_2_1_1_2_1_11_s1.Spec.post i o
    | .req_2_1_1_2_1_7_s1 i => ∃ o, m' = .res_2_1_1_2_1_7_s1 o ∧ L0_2_1_1_2_1_7_s1.Spec.post i o
    | .req_2_1_1_2_1_8_s1 i => ∃ o, m' = .res_2_1_1_2_1_8_s1 o ∧ L0_2_1_1_2_1_8_s1.Spec.post i o
    | .req_2_1_1_2_1_9_s1 i => ∃ o, m' = .res_2_1_1_2_1_9_s1 o ∧ L0_2_1_1_2_1_9_s1.Spec.post i o
    | .req_2_5_2_4_s1 i => ∃ o, m' = .res_2_5_2_4_s1 o ∧ L0_2_5_2_4_s1.Spec.post i o
    | .req_2_6_3_4_s1 i => ∃ o, m' = .res_2_6_3_4_s1 o ∧ L0_2_6_3_4_s1.Spec.post i o
    | _ => False

-- ===== component Role =====

def Role_pre_2_1_1_2_1_1_s1 (i : L0_2_1_1_2_1_1_s1.Input) : Prop := i.username ≠ "" ∧ i.password ≠ "" ∧ i.roles.Nodup
def Role_post_2_1_1_2_1_1_s1 (i : L0_2_1_1_2_1_1_s1.Input) (o : L0_2_1_1_2_1_1_s1.Output) : Prop := 
  o.success = true ↔ 
  ∃ r ∈ i.roles, r.name ≠ "" ∧ 
  o.user = { username := i.username, password := i.password, roles := i.roles }

def Role_pre_2_1_1_2_1_7_s1 (i : L0_2_1_1_2_1_7_s1.Input) : Prop := i.templateUser.username ≠ "" ∧ i.additionalRoles.Nodup
def Role_post_2_1_1_2_1_7_s1 (i : L0_2_1_1_2_1_7_s1.Input) (o : L0_2_1_1_2_1_7_s1.Output) : Prop := o.newUser.username = i.templateUser.username ∧ o.newUser.roles = i.templateUser.roles ++ i.additionalRoles

def Role_pre_2_1_1_2_1_8_s1 (i : L0_2_1_1_2_1_8_s1.Input) : Prop := i.username ≠ "" ∧ i.roles.Nodup ∧ i.divisions.Nodup
def Role_post_2_1_1_2_1_8_s1 (i : L0_2_1_1_2_1_8_s1.Input) (o : L0_2_1_1_2_1_8_s1.Output) : Prop := o.username = i.username ∧ o.roles = i.roles ∧ o.divisions = i.divisions ∧ o.saved = true

/-- Component Role: owns 2.1.1.2.1.1/S1, 2.1.1.2.1.7/S1, 2.1.1.2.1.8/S1. -/
def RoleContract : Contract UserSysMsg UserSysMsg where
  pre := fun m => match m with
    | .req_2_1_1_2_1_1_s1 i => Role_pre_2_1_1_2_1_1_s1 i
    | .req_2_1_1_2_1_10_s1 i => L0_2_1_1_2_1_10_s1.Spec.pre i
    | .req_2_1_1_2_1_11_s1 i => L0_2_1_1_2_1_11_s1.Spec.pre i
    | .req_2_1_1_2_1_7_s1 i => Role_pre_2_1_1_2_1_7_s1 i
    | .req_2_1_1_2_1_8_s1 i => Role_pre_2_1_1_2_1_8_s1 i
    | .req_2_1_1_2_1_9_s1 i => L0_2_1_1_2_1_9_s1.Spec.pre i
    | .req_2_5_2_4_s1 i => L0_2_5_2_4_s1.Spec.pre i
    | .req_2_6_3_4_s1 i => L0_2_6_3_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_2_1_1_2_1_1_s1 i => ∃ o, m' = .res_2_1_1_2_1_1_s1 o ∧ Role_post_2_1_1_2_1_1_s1 i o
    | .req_2_1_1_2_1_7_s1 i => ∃ o, m' = .res_2_1_1_2_1_7_s1 o ∧ Role_post_2_1_1_2_1_7_s1 i o
    | .req_2_1_1_2_1_8_s1 i => ∃ o, m' = .res_2_1_1_2_1_8_s1 o ∧ Role_post_2_1_1_2_1_8_s1 i o
    | _ => m' = m

theorem trace_pre_Role_2_1_1_2_1_1_s1 : ∀ i : L0_2_1_1_2_1_1_s1.Input, L0_2_1_1_2_1_1_s1.Spec.pre i → Role_pre_2_1_1_2_1_1_s1 i := by
  intros
  first
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; done)
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; omega)
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; decide)
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; grind)
  | (unfold Role_pre_2_1_1_2_1_1_s1 Role_post_2_1_1_2_1_1_s1 at *; simp_all; done)
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1])

theorem trace_post_Role_2_1_1_2_1_1_s1 : ∀ (i : L0_2_1_1_2_1_1_s1.Input) (o : L0_2_1_1_2_1_1_s1.Output), L0_2_1_1_2_1_1_s1.Spec.pre i → Role_post_2_1_1_2_1_1_s1 i o → L0_2_1_1_2_1_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; done)
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; omega)
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; decide)
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; grind)
  | (unfold Role_pre_2_1_1_2_1_1_s1 Role_post_2_1_1_2_1_1_s1 at *; simp_all; done)
  | (simp_all [Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, L0_2_1_1_2_1_1_s1.Spec, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1])

theorem trace_pre_Role_2_1_1_2_1_7_s1 : ∀ i : L0_2_1_1_2_1_7_s1.Input, L0_2_1_1_2_1_7_s1.Spec.pre i → Role_pre_2_1_1_2_1_7_s1 i := by
  intros
  first
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; done)
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; omega)
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; decide)
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; grind)
  | (unfold Role_pre_2_1_1_2_1_7_s1 Role_post_2_1_1_2_1_7_s1 at *; simp_all; done)
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1])

theorem trace_post_Role_2_1_1_2_1_7_s1 : ∀ (i : L0_2_1_1_2_1_7_s1.Input) (o : L0_2_1_1_2_1_7_s1.Output), L0_2_1_1_2_1_7_s1.Spec.pre i → Role_post_2_1_1_2_1_7_s1 i o → L0_2_1_1_2_1_7_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; done)
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; omega)
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; decide)
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1]; grind)
  | (unfold Role_pre_2_1_1_2_1_7_s1 Role_post_2_1_1_2_1_7_s1 at *; simp_all; done)
  | (simp_all [Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1, L0_2_1_1_2_1_7_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1])

theorem trace_pre_Role_2_1_1_2_1_8_s1 : ∀ i : L0_2_1_1_2_1_8_s1.Input, L0_2_1_1_2_1_8_s1.Spec.pre i → Role_pre_2_1_1_2_1_8_s1 i := by
  intros
  first
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1]; done)
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1]; omega)
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1]; decide)
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1]; grind)
  | (unfold Role_pre_2_1_1_2_1_8_s1 Role_post_2_1_1_2_1_8_s1 at *; simp_all; done)
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1])

theorem trace_post_Role_2_1_1_2_1_8_s1 : ∀ (i : L0_2_1_1_2_1_8_s1.Input) (o : L0_2_1_1_2_1_8_s1.Output), L0_2_1_1_2_1_8_s1.Spec.pre i → Role_post_2_1_1_2_1_8_s1 i o → L0_2_1_1_2_1_8_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1]; done)
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1]; omega)
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1]; decide)
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1]; grind)
  | (unfold Role_pre_2_1_1_2_1_8_s1 Role_post_2_1_1_2_1_8_s1 at *; simp_all; done)
  | (simp_all [Role_pre_2_1_1_2_1_8_s1, Role_post_2_1_1_2_1_8_s1, L0_2_1_1_2_1_8_s1.Spec, Role_pre_2_1_1_2_1_1_s1, Role_post_2_1_1_2_1_1_s1, Role_pre_2_1_1_2_1_7_s1, Role_post_2_1_1_2_1_7_s1])

-- ===== component User =====

def User_pre_2_1_1_2_1_11_s1 (i : L0_2_1_1_2_1_11_s1.Input) : Prop := i.username ≠ "" ∧ i.password ≠ ""
def User_post_2_1_1_2_1_11_s1 (i : L0_2_1_1_2_1_11_s1.Input) (o : L0_2_1_1_2_1_11_s1.Output) : Prop := 
  (o.message = "User data saved successfully." ↔ i.confirm) ∧
  (o.message = "Operation cancelled." ↔ i.cancel)

def User_pre_2_1_1_2_1_9_s1 (i : L0_2_1_1_2_1_9_s1.Input) : Prop := i.displayName ≠ "" ∨ i.userName ≠ ""
def User_post_2_1_1_2_1_9_s1 (i : L0_2_1_1_2_1_9_s1.Input) (o : L0_2_1_1_2_1_9_s1.Output) : Prop := o.exists_ = true ↔
  (i.userTables.any (fun table => table.contains i.displayName) ∨
   i.userTables.any (fun table => table.contains i.userName))

def User_pre_2_5_2_4_s1 (i : L0_2_5_2_4_s1.Input) : Prop := i.userRedirected = true ∧ i.errorPage = "xxx"
def User_post_2_5_2_4_s1 (i : L0_2_5_2_4_s1.Input) (o : L0_2_5_2_4_s1.Output) : Prop := o.notificationSent = true ∧ (o.notificationSent = i.userRedirected ∧ (o.notificationSent = true ↔ i.userRedirected = true))

def User_pre_2_6_3_4_s1 (i : L0_2_6_3_4_s1.Input) : Prop := i.buildNotes ≠ "" ∧ i.projectTeamEmails.Nodup
def User_post_2_6_3_4_s1 (i : L0_2_6_3_4_s1.Input) (o : L0_2_6_3_4_s1.Output) : Prop := o.sentToProjectTeam = true ∧ (o.buildNotes = i.buildNotes ∧ o.projectTeamEmails = i.projectTeamEmails)

-- harness fallback for 2.1.1.2.1.10/S1 (trace `post` not proved): its contract is its L0 spec
def User_pre_2_1_1_2_1_10_s1 (i : L0_2_1_1_2_1_10_s1.Input) : Prop := L0_2_1_1_2_1_10_s1.Spec.pre i
def User_post_2_1_1_2_1_10_s1 (i : L0_2_1_1_2_1_10_s1.Input) (o : L0_2_1_1_2_1_10_s1.Output) : Prop := L0_2_1_1_2_1_10_s1.Spec.post i o

/-- Component User: owns 2.1.1.2.1.10/S1, 2.1.1.2.1.11/S1, 2.1.1.2.1.9/S1, 2.5.2.4/S1, 2.6.3.4/S1. -/
def UserContract : Contract UserSysMsg UserSysMsg where
  pre := fun m => match m with
    | .req_2_1_1_2_1_1_s1 i => L0_2_1_1_2_1_1_s1.Spec.pre i
    | .req_2_1_1_2_1_10_s1 i => User_pre_2_1_1_2_1_10_s1 i
    | .req_2_1_1_2_1_11_s1 i => User_pre_2_1_1_2_1_11_s1 i
    | .req_2_1_1_2_1_7_s1 i => L0_2_1_1_2_1_7_s1.Spec.pre i
    | .req_2_1_1_2_1_8_s1 i => L0_2_1_1_2_1_8_s1.Spec.pre i
    | .req_2_1_1_2_1_9_s1 i => User_pre_2_1_1_2_1_9_s1 i
    | .req_2_5_2_4_s1 i => User_pre_2_5_2_4_s1 i
    | .req_2_6_3_4_s1 i => User_pre_2_6_3_4_s1 i
    | _ => True
  post := fun m m' => match m with
    | .req_2_1_1_2_1_10_s1 i => ∃ o, m' = .res_2_1_1_2_1_10_s1 o ∧ User_post_2_1_1_2_1_10_s1 i o
    | .req_2_1_1_2_1_11_s1 i => ∃ o, m' = .res_2_1_1_2_1_11_s1 o ∧ User_post_2_1_1_2_1_11_s1 i o
    | .req_2_1_1_2_1_9_s1 i => ∃ o, m' = .res_2_1_1_2_1_9_s1 o ∧ User_post_2_1_1_2_1_9_s1 i o
    | .req_2_5_2_4_s1 i => ∃ o, m' = .res_2_5_2_4_s1 o ∧ User_post_2_5_2_4_s1 i o
    | .req_2_6_3_4_s1 i => ∃ o, m' = .res_2_6_3_4_s1 o ∧ User_post_2_6_3_4_s1 i o
    | _ => m' = m

theorem trace_pre_User_2_1_1_2_1_10_s1 : ∀ i : L0_2_1_1_2_1_10_s1.Input, L0_2_1_1_2_1_10_s1.Spec.pre i → User_pre_2_1_1_2_1_10_s1 i := by
  intro i h
  exact h

theorem trace_post_User_2_1_1_2_1_10_s1 : ∀ (i : L0_2_1_1_2_1_10_s1.Input) (o : L0_2_1_1_2_1_10_s1.Output), L0_2_1_1_2_1_10_s1.Spec.pre i → User_post_2_1_1_2_1_10_s1 i o → L0_2_1_1_2_1_10_s1.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_User_2_1_1_2_1_11_s1 : ∀ i : L0_2_1_1_2_1_11_s1.Input, L0_2_1_1_2_1_11_s1.Spec.pre i → User_pre_2_1_1_2_1_11_s1 i := by
  intros
  first
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; done)
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; omega)
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; decide)
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; grind)
  | (unfold User_pre_2_1_1_2_1_11_s1 User_post_2_1_1_2_1_11_s1 at *; simp_all; done)
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1])

theorem trace_post_User_2_1_1_2_1_11_s1 : ∀ (i : L0_2_1_1_2_1_11_s1.Input) (o : L0_2_1_1_2_1_11_s1.Output), L0_2_1_1_2_1_11_s1.Spec.pre i → User_post_2_1_1_2_1_11_s1 i o → L0_2_1_1_2_1_11_s1.Spec.post i o := by
  intros
  first
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; done)
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; omega)
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; decide)
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; grind)
  | (unfold User_pre_2_1_1_2_1_11_s1 User_post_2_1_1_2_1_11_s1 at *; simp_all; done)
  | (simp_all [User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, L0_2_1_1_2_1_11_s1.Spec, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1])

theorem trace_pre_User_2_1_1_2_1_9_s1 : ∀ i : L0_2_1_1_2_1_9_s1.Input, L0_2_1_1_2_1_9_s1.Spec.pre i → User_pre_2_1_1_2_1_9_s1 i := by
  intros
  first
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; done)
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; omega)
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; decide)
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; grind)
  | (unfold User_pre_2_1_1_2_1_9_s1 User_post_2_1_1_2_1_9_s1 at *; simp_all; done)
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1])

theorem trace_post_User_2_1_1_2_1_9_s1 : ∀ (i : L0_2_1_1_2_1_9_s1.Input) (o : L0_2_1_1_2_1_9_s1.Output), L0_2_1_1_2_1_9_s1.Spec.pre i → User_post_2_1_1_2_1_9_s1 i o → L0_2_1_1_2_1_9_s1.Spec.post i o := by
  intros
  first
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; done)
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; omega)
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; decide)
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; grind)
  | (unfold User_pre_2_1_1_2_1_9_s1 User_post_2_1_1_2_1_9_s1 at *; simp_all; done)
  | (simp_all [User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, L0_2_1_1_2_1_9_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1])

theorem trace_pre_User_2_5_2_4_s1 : ∀ i : L0_2_5_2_4_s1.Input, L0_2_5_2_4_s1.Spec.pre i → User_pre_2_5_2_4_s1 i := by
  intros
  first
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; done)
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; omega)
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; decide)
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; grind)
  | (unfold User_pre_2_5_2_4_s1 User_post_2_5_2_4_s1 at *; simp_all; done)
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1])

theorem trace_post_User_2_5_2_4_s1 : ∀ (i : L0_2_5_2_4_s1.Input) (o : L0_2_5_2_4_s1.Output), L0_2_5_2_4_s1.Spec.pre i → User_post_2_5_2_4_s1 i o → L0_2_5_2_4_s1.Spec.post i o := by
  intros
  first
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; done)
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; omega)
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; decide)
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; grind)
  | (unfold User_pre_2_5_2_4_s1 User_post_2_5_2_4_s1 at *; simp_all; done)
  | (simp_all [User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, L0_2_5_2_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1])

theorem trace_pre_User_2_6_3_4_s1 : ∀ i : L0_2_6_3_4_s1.Input, L0_2_6_3_4_s1.Spec.pre i → User_pre_2_6_3_4_s1 i := by
  intros
  first
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; done)
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; omega)
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; decide)
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; grind)
  | (unfold User_pre_2_6_3_4_s1 User_post_2_6_3_4_s1 at *; simp_all; done)
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1])

theorem trace_post_User_2_6_3_4_s1 : ∀ (i : L0_2_6_3_4_s1.Input) (o : L0_2_6_3_4_s1.Output), L0_2_6_3_4_s1.Spec.pre i → User_post_2_6_3_4_s1 i o → L0_2_6_3_4_s1.Spec.post i o := by
  intros
  first
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; done)
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; omega)
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; decide)
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1]; grind)
  | (unfold User_pre_2_6_3_4_s1 User_post_2_6_3_4_s1 at *; simp_all; done)
  | (simp_all [User_pre_2_6_3_4_s1, User_post_2_6_3_4_s1, L0_2_6_3_4_s1.Spec, User_pre_2_1_1_2_1_11_s1, User_post_2_1_1_2_1_11_s1, User_pre_2_1_1_2_1_9_s1, User_post_2_1_1_2_1_9_s1, User_pre_2_5_2_4_s1, User_post_2_5_2_4_s1, User_pre_2_1_1_2_1_10_s1, User_post_2_1_1_2_1_10_s1])

theorem po1_Role_User : Contract.Compatible RoleContract UserContract := by
  intro m m' hpre hpost
  cases m with
  | req_2_1_1_2_1_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_1_1_2_1_1_s1 o => cases hpost; exact trivial
  | req_2_1_1_2_1_10_s1 i => cases hpost; exact trace_pre_User_2_1_1_2_1_10_s1 i hpre
  | res_2_1_1_2_1_10_s1 o => cases hpost; exact trivial
  | req_2_1_1_2_1_11_s1 i => cases hpost; exact trace_pre_User_2_1_1_2_1_11_s1 i hpre
  | res_2_1_1_2_1_11_s1 o => cases hpost; exact trivial
  | req_2_1_1_2_1_7_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_1_1_2_1_7_s1 o => cases hpost; exact trivial
  | req_2_1_1_2_1_8_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_1_1_2_1_8_s1 o => cases hpost; exact trivial
  | req_2_1_1_2_1_9_s1 i => cases hpost; exact trace_pre_User_2_1_1_2_1_9_s1 i hpre
  | res_2_1_1_2_1_9_s1 o => cases hpost; exact trivial
  | req_2_5_2_4_s1 i => cases hpost; exact trace_pre_User_2_5_2_4_s1 i hpre
  | res_2_5_2_4_s1 o => cases hpost; exact trivial
  | req_2_6_3_4_s1 i => cases hpost; exact trace_pre_User_2_6_3_4_s1 i hpre
  | res_2_6_3_4_s1 o => cases hpost; exact trivial

theorem po2_UserSys : Contract.Refines ((RoleContract).seq UserContract) UserSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_2_1_1_2_1_1_s1 i => exact trace_pre_Role_2_1_1_2_1_1_s1 i h
    | res_2_1_1_2_1_1_s1 o => cases h
    | req_2_1_1_2_1_10_s1 i => exact h
    | res_2_1_1_2_1_10_s1 o => cases h
    | req_2_1_1_2_1_11_s1 i => exact h
    | res_2_1_1_2_1_11_s1 o => cases h
    | req_2_1_1_2_1_7_s1 i => exact trace_pre_Role_2_1_1_2_1_7_s1 i h
    | res_2_1_1_2_1_7_s1 o => cases h
    | req_2_1_1_2_1_8_s1 i => exact trace_pre_Role_2_1_1_2_1_8_s1 i h
    | res_2_1_1_2_1_8_s1 o => cases h
    | req_2_1_1_2_1_9_s1 i => exact h
    | res_2_1_1_2_1_9_s1 o => cases h
    | req_2_5_2_4_s1 i => exact h
    | res_2_5_2_4_s1 o => cases h
    | req_2_6_3_4_s1 i => exact h
    | res_2_6_3_4_s1 o => cases h
  · intro m z hpre h
    obtain ⟨y1, h1, h2⟩ := h
    cases m with
    | req_2_1_1_2_1_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Role_2_1_1_2_1_1_s1 i o hpre h1⟩
    | res_2_1_1_2_1_1_s1 o => cases hpre
    | req_2_1_1_2_1_10_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_User_2_1_1_2_1_10_s1 i o hpre h2⟩
    | res_2_1_1_2_1_10_s1 o => cases hpre
    | req_2_1_1_2_1_11_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_User_2_1_1_2_1_11_s1 i o hpre h2⟩
    | res_2_1_1_2_1_11_s1 o => cases hpre
    | req_2_1_1_2_1_7_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Role_2_1_1_2_1_7_s1 i o hpre h1⟩
    | res_2_1_1_2_1_7_s1 o => cases hpre
    | req_2_1_1_2_1_8_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Role_2_1_1_2_1_8_s1 i o hpre h1⟩
    | res_2_1_1_2_1_8_s1 o => cases hpre
    | req_2_1_1_2_1_9_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_User_2_1_1_2_1_9_s1 i o hpre h2⟩
    | res_2_1_1_2_1_9_s1 o => cases hpre
    | req_2_5_2_4_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_User_2_5_2_4_s1 i o hpre h2⟩
    | res_2_5_2_4_s1 o => cases hpre
    | req_2_6_3_4_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_User_2_6_3_4_s1 i o hpre h2⟩
    | res_2_6_3_4_s1 o => cases hpre

theorem system_sound_UserSys {f1 : UserSysMsg → UserSysMsg} {f2 : UserSysMsg → UserSysMsg}
    (h1 : RoleContract.Satisfies f1)
    (h2 : UserContract.Satisfies f2) :
    UserSysSystemSpec.Satisfies (f2 ∘ f1) :=
  Contract.system_sound po1_Role_User po2_UserSys h1 h2
