import ContractForge
open ContractForge

-- L1 architecture of EntrySys (generated; statements by the harness)

-- locked context sha a577c6a84bdd; chain: Entry → Password

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_2_5_i4
-- 2.5/I4
structure Input where
  passwords : List String
  active    : Bool
  deriving DecidableEq, Repr

structure Output where
  passwords : List String
  active    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.active
  post := fun i o => o.active = i.active ∧
                     (o.passwords.length = i.passwords.length ∧
                      ∀ p ∈ o.passwords, p ≠ "")

-- IMPL: ARC4 encryption algorithm is used with a random 12 bytes long key
end L0_2_5_i4

namespace L0_3_10_1_s1
-- 3.10.1/S1
structure Entry where
  description : String
  deriving DecidableEq, Repr

structure Input where
  description : String
  deriving DecidableEq, Repr

structure Output where
  added : Bool
  description : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.description ≠ ""
  post := fun i o => o.added = true ∧
                     (o.description = i.description ↔ i.description ≠ "")
end L0_3_10_1_s1

namespace L0_3_10_1_s6
-- 3.10.1/S6
structure Input where
  description : Option String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.accepted = true ↔ i.description = none
end L0_3_10_1_s6

namespace L0_3_10_3_r11
-- 3.10.3/R11
structure Group where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Entry where
  id : Nat
  name : String
  groupId : Nat
  deriving DecidableEq, Repr

structure Input where
  name : String
  groupId : Nat
  deriving DecidableEq, Repr

structure Output where
  id : Nat
  name : String
  groupId : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.groupId ≠ 0
  post := fun i o => o.groupId = i.groupId ∧
                     o.name = i.name ∧
                     o.id ≠ 0
end L0_3_10_3_r11

namespace L0_3_11_1_s1
-- 3.11.1/S1
structure Entry where
  description : String
  context     : String
  index       : Nat
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  index   : Nat
  newContext : String
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.index < i.entries.length
  post := fun i o => o.entries = i.entries.map (fun e => if e.index = i.index then { e with context := i.newContext } else e)
end L0_3_11_1_s1

namespace L0_3_11_1_s2
-- 3.11.1/S2
structure Input where
  entryId : Nat
  deriving DecidableEq, Repr

structure Output where
  description : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.entryId ≠ 0
  post := fun i o => o.description = "This can be done by selecting view/edit entry."
end L0_3_11_1_s2

namespace L0_3_11_1_s5
-- 3.11.1/S5
structure Input where
  group    : String
  title    : String
  username : String
  password : String
  url      : String
  notes    : String
  expirationDate : String
  attachmentFile : Option String
  deriving DecidableEq, Repr

structure Output where
  group    : String
  title    : String
  username : String
  password : String
  url      : String
  notes    : String
  expirationDate : String
  attachmentFile : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o =>
    i.group    = o.group    ∧
    i.title    = o.title    ∧
    i.username = o.username ∧
    i.password = o.password ∧
    i.url      = o.url      ∧
    i.notes    = o.notes    ∧
    i.expirationDate = o.expirationDate ∧
    i.attachmentFile = o.attachmentFile
end L0_3_11_1_s5

namespace L0_3_11_3_r15
-- 3.11.3/R15
structure Input where
  password  : String
  repeatPassword : String
  changeRepeatPassword : Bool
  deriving DecidableEq, Repr

structure Output where
  password  : String
  repeatPassword : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.password = i.password ∧
                     (if i.changeRepeatPassword then
                        o.repeatPassword = i.password
                      else
                        o.repeatPassword = i.repeatPassword)
end L0_3_11_3_r15

namespace L0_3_13_1_s1
-- 3.13.1/S1
structure Entry where
  id    : Nat
  title : String
  content : String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  selected : Option Entry
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  deleted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected.isSome
  post := fun i o => o.deleted = true ↔
    ∃ e ∈ i.entries, i.selected.getD e = e ∧
    o.entries = i.entries.filter (fun e' => e' ≠ e)
end L0_3_13_1_s1

namespace L0_3_13_3_s1
-- 3.13.3/S1
structure Entry where
  id   : Nat
  data : String
  deriving DecidableEq, Repr

structure Input where
  entries   : List Entry
  selectedId: Nat
  deriving DecidableEq, Repr

structure Output where
  deleted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedId ≠ 0 ∧ ∃ e ∈ i.entries, e.id = i.selectedId
  post := fun i o => o.deleted = true ↔ i.selectedId ≠ 0 ∧ ∃ e ∈ i.entries, e.id = i.selectedId
end L0_3_13_3_s1

namespace L0_3_21_1_s3
-- 3.21.1/S3
structure TANEntry where
  title  : String
  content: String
  deriving DecidableEq, Repr

structure Input where
  title  : String
  entries : List TANEntry
  deriving DecidableEq, Repr

structure Output where
  entries : List TANEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => 
    ∀ e ∈ o.entries, 
      (e.title.contains "TAN" = true) ∧
      (e.title = i.title ∨ e.title.contains "TAN" = true)
end L0_3_21_1_s3

namespace L0_3_21_1_s4
-- 3.21.1/S4
structure TANEntry where
  title   : String
  username: String
  url     : String
  notes   : List String
  deriving DecidableEq, Repr

structure Input where
  entry : TANEntry
  newNotes : List String
  deriving DecidableEq, Repr

structure Output where
  entry : TANEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o =>
    o.entry.title   = i.entry.title   ∧
    o.entry.username= i.entry.username∧
    o.entry.url     = i.entry.url     ∧
    o.entry.notes   = i.entry.notes ++ i.newNotes
end L0_3_21_1_s4

namespace L0_3_3_1_s1
-- 3.3.1/S1
structure Entry where
  name   : String
  password: String
  group  : String
  subgroups : List String
  deriving DecidableEq, Repr

structure Group where
  name : String
  subgroups : List String
  deriving DecidableEq, Repr

structure Input where
  entries : List Entry
  groups  : List Group
  deriving DecidableEq, Repr

structure Output where
  entries : List Entry
  groups  : List Group
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.entries.Nodup ∧ i.groups.Nodup
  post := fun i o => o.entries = i.entries ∧
                     o.groups = i.groups ∧
                     (o.entries.length = i.entries.length ∧
                      o.groups.length = i.groups.length)
end L0_3_3_1_s1

namespace L0_3_4_1_s4
-- 3.4.1/S4
structure BackupEntry where
  passwordGroup : String
  groupTree     : String
  title         : String
  username      : String
  password      : String
  url           : String
  notes         : String
  creationTime  : Nat
  lastAccess    : Nat
  lastModification : Nat
  expires       : Nat
  icon          : String
  uuid          : String
  attachment    : String
  deriving DecidableEq, Repr

structure Input where
  entries : List BackupEntry
  deriving DecidableEq, Repr

structure Output where
  selectedEntries : List BackupEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.selectedEntries = i.entries.filter (fun e => 
    e.passwordGroup ≠ "" ∨ e.groupTree ≠ "" ∨ e.title ≠ "" ∨ e.username ≠ "" ∨
    e.password ≠ "" ∨ e.url ≠ "" ∨ e.notes ≠ "" ∨ 0 < e.creationTime ∨
    0 < e.lastAccess ∨ 0 < e.lastModification ∨ 0 < e.expires ∨
    e.icon ≠ "" ∨ e.uuid ≠ "" ∨ e.attachment ≠ "")
end L0_3_4_1_s4

namespace L0_3_6_1_s2
-- 3.6.1/S2
structure Group where
  name   : String
  parent : Option Nat
  deriving DecidableEq, Repr

structure Input where
  name   : String
  parent : Option Nat
  deriving DecidableEq, Repr

structure Output where
  name   : String
  parent : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ ""
  post := fun i o => o.name = i.name ∧
                     (o.parent = i.parent ∨ (o.parent = none ∧ i.parent.isSome))
end L0_3_6_1_s2

namespace L0_3_6_1_s3
-- 3.6.1/S3
structure Group where
  name   : String
  entries : List String
  deriving DecidableEq, Repr

structure Input where
  name   : String
  entries : List String
  deriving DecidableEq, Repr

structure Output where
  name   : String
  entries : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ ""
  post := fun i o => o.name = i.name ∧
                     (o.entries.length = i.entries.length ∧
                      ∀ j ∈ o.entries, ∃ k ∈ i.entries, j = k)
end L0_3_6_1_s3

namespace L0_3_9_1_s3
-- 3.9.1/S3
structure Input where
  title     : Option String
  username  : Option String
  password  : Option String
  url      : Option String
  notes    : Option String
  groupName : Option String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => 
    (∀ r ∈ o.results, 
      (i.title.isSome → r = "title") ∧
      (i.username.isSome → r = "username") ∧
      (i.password.isSome → r = "password") ∧
      (i.url.isSome → r = "url") ∧
      (i.notes.isSome → r = "notes") ∧
      (i.groupName.isSome → r = "group name")) ∧
    (o.results = [] ↔ i.title.isNone ∧ i.username.isNone ∧ i.password.isNone ∧ i.url.isNone ∧ i.notes.isNone ∧ i.groupName.isNone)
end L0_3_9_1_s3

/-- Messages of EntrySys: a request to and a response from each operation. -/
inductive EntrySysMsg where
  | req_2_5_i4 (i : L0_2_5_i4.Input)
  | res_2_5_i4 (o : L0_2_5_i4.Output)
  | req_3_10_1_s1 (i : L0_3_10_1_s1.Input)
  | res_3_10_1_s1 (o : L0_3_10_1_s1.Output)
  | req_3_10_1_s6 (i : L0_3_10_1_s6.Input)
  | res_3_10_1_s6 (o : L0_3_10_1_s6.Output)
  | req_3_10_3_r11 (i : L0_3_10_3_r11.Input)
  | res_3_10_3_r11 (o : L0_3_10_3_r11.Output)
  | req_3_11_1_s1 (i : L0_3_11_1_s1.Input)
  | res_3_11_1_s1 (o : L0_3_11_1_s1.Output)
  | req_3_11_1_s2 (i : L0_3_11_1_s2.Input)
  | res_3_11_1_s2 (o : L0_3_11_1_s2.Output)
  | req_3_11_1_s5 (i : L0_3_11_1_s5.Input)
  | res_3_11_1_s5 (o : L0_3_11_1_s5.Output)
  | req_3_11_3_r15 (i : L0_3_11_3_r15.Input)
  | res_3_11_3_r15 (o : L0_3_11_3_r15.Output)
  | req_3_13_1_s1 (i : L0_3_13_1_s1.Input)
  | res_3_13_1_s1 (o : L0_3_13_1_s1.Output)
  | req_3_13_3_s1 (i : L0_3_13_3_s1.Input)
  | res_3_13_3_s1 (o : L0_3_13_3_s1.Output)
  | req_3_21_1_s3 (i : L0_3_21_1_s3.Input)
  | res_3_21_1_s3 (o : L0_3_21_1_s3.Output)
  | req_3_21_1_s4 (i : L0_3_21_1_s4.Input)
  | res_3_21_1_s4 (o : L0_3_21_1_s4.Output)
  | req_3_3_1_s1 (i : L0_3_3_1_s1.Input)
  | res_3_3_1_s1 (o : L0_3_3_1_s1.Output)
  | req_3_4_1_s4 (i : L0_3_4_1_s4.Input)
  | res_3_4_1_s4 (o : L0_3_4_1_s4.Output)
  | req_3_6_1_s2 (i : L0_3_6_1_s2.Input)
  | res_3_6_1_s2 (o : L0_3_6_1_s2.Output)
  | req_3_6_1_s3 (i : L0_3_6_1_s3.Input)
  | res_3_6_1_s3 (o : L0_3_6_1_s3.Output)
  | req_3_9_1_s3 (i : L0_3_9_1_s3.Input)
  | res_3_9_1_s3 (o : L0_3_9_1_s3.Output)

/-- The system spec of EntrySys: every L0 spec of the group, one case per operation. -/
def EntrySysSystemSpec : Contract EntrySysMsg EntrySysMsg where
  pre := fun m => match m with
    | .req_2_5_i4 i => L0_2_5_i4.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_1_s6 i => L0_3_10_1_s6.Spec.pre i
    | .req_3_10_3_r11 i => L0_3_10_3_r11.Spec.pre i
    | .req_3_11_1_s1 i => L0_3_11_1_s1.Spec.pre i
    | .req_3_11_1_s2 i => L0_3_11_1_s2.Spec.pre i
    | .req_3_11_1_s5 i => L0_3_11_1_s5.Spec.pre i
    | .req_3_11_3_r15 i => L0_3_11_3_r15.Spec.pre i
    | .req_3_13_1_s1 i => L0_3_13_1_s1.Spec.pre i
    | .req_3_13_3_s1 i => L0_3_13_3_s1.Spec.pre i
    | .req_3_21_1_s3 i => L0_3_21_1_s3.Spec.pre i
    | .req_3_21_1_s4 i => L0_3_21_1_s4.Spec.pre i
    | .req_3_3_1_s1 i => L0_3_3_1_s1.Spec.pre i
    | .req_3_4_1_s4 i => L0_3_4_1_s4.Spec.pre i
    | .req_3_6_1_s2 i => L0_3_6_1_s2.Spec.pre i
    | .req_3_6_1_s3 i => L0_3_6_1_s3.Spec.pre i
    | .req_3_9_1_s3 i => L0_3_9_1_s3.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_2_5_i4 i => ∃ o, m' = .res_2_5_i4 o ∧ L0_2_5_i4.Spec.post i o
    | .req_3_10_1_s1 i => ∃ o, m' = .res_3_10_1_s1 o ∧ L0_3_10_1_s1.Spec.post i o
    | .req_3_10_1_s6 i => ∃ o, m' = .res_3_10_1_s6 o ∧ L0_3_10_1_s6.Spec.post i o
    | .req_3_10_3_r11 i => ∃ o, m' = .res_3_10_3_r11 o ∧ L0_3_10_3_r11.Spec.post i o
    | .req_3_11_1_s1 i => ∃ o, m' = .res_3_11_1_s1 o ∧ L0_3_11_1_s1.Spec.post i o
    | .req_3_11_1_s2 i => ∃ o, m' = .res_3_11_1_s2 o ∧ L0_3_11_1_s2.Spec.post i o
    | .req_3_11_1_s5 i => ∃ o, m' = .res_3_11_1_s5 o ∧ L0_3_11_1_s5.Spec.post i o
    | .req_3_11_3_r15 i => ∃ o, m' = .res_3_11_3_r15 o ∧ L0_3_11_3_r15.Spec.post i o
    | .req_3_13_1_s1 i => ∃ o, m' = .res_3_13_1_s1 o ∧ L0_3_13_1_s1.Spec.post i o
    | .req_3_13_3_s1 i => ∃ o, m' = .res_3_13_3_s1 o ∧ L0_3_13_3_s1.Spec.post i o
    | .req_3_21_1_s3 i => ∃ o, m' = .res_3_21_1_s3 o ∧ L0_3_21_1_s3.Spec.post i o
    | .req_3_21_1_s4 i => ∃ o, m' = .res_3_21_1_s4 o ∧ L0_3_21_1_s4.Spec.post i o
    | .req_3_3_1_s1 i => ∃ o, m' = .res_3_3_1_s1 o ∧ L0_3_3_1_s1.Spec.post i o
    | .req_3_4_1_s4 i => ∃ o, m' = .res_3_4_1_s4 o ∧ L0_3_4_1_s4.Spec.post i o
    | .req_3_6_1_s2 i => ∃ o, m' = .res_3_6_1_s2 o ∧ L0_3_6_1_s2.Spec.post i o
    | .req_3_6_1_s3 i => ∃ o, m' = .res_3_6_1_s3 o ∧ L0_3_6_1_s3.Spec.post i o
    | .req_3_9_1_s3 i => ∃ o, m' = .res_3_9_1_s3 o ∧ L0_3_9_1_s3.Spec.post i o
    | _ => False

-- ===== component Entry =====

def Entry_pre_3_10_1_s1 (i : L0_3_10_1_s1.Input) : Prop := i.description ≠ ""
def Entry_post_3_10_1_s1 (i : L0_3_10_1_s1.Input) (o : L0_3_10_1_s1.Output) : Prop := 
  o.added = true ∧ (o.description = i.description ↔ i.description ≠ "")

def Entry_pre_3_10_1_s6 (i : L0_3_10_1_s6.Input) : Prop := true
def Entry_post_3_10_1_s6 (i : L0_3_10_1_s6.Input) (o : L0_3_10_1_s6.Output) : Prop := o.accepted = true ↔ i.description = none

def Entry_pre_3_10_3_r11 (i : L0_3_10_3_r11.Input) : Prop := i.groupId ≠ 0
def Entry_post_3_10_3_r11 (i : L0_3_10_3_r11.Input) (o : L0_3_10_3_r11.Output) : Prop := 
  o.groupId = i.groupId ∧ o.name = i.name ∧ o.id ≠ 0

def Entry_pre_3_11_1_s1 (i : L0_3_11_1_s1.Input) : Prop := i.index < i.entries.length
def Entry_post_3_11_1_s1 (i : L0_3_11_1_s1.Input) (o : L0_3_11_1_s1.Output) : Prop := 
  o.entries = i.entries.map (fun e => if e.index = i.index then { e with context := i.newContext } else e)

def Entry_pre_3_11_1_s2 (i : L0_3_11_1_s2.Input) : Prop := i.entryId ≠ 0
def Entry_post_3_11_1_s2 (i : L0_3_11_1_s2.Input) (o : L0_3_11_1_s2.Output) : Prop := o.description = "This can be done by selecting view/edit entry."

def Entry_pre_3_13_1_s1 (i : L0_3_13_1_s1.Input) : Prop := i.selected.isSome
def Entry_post_3_13_1_s1 (i : L0_3_13_1_s1.Input) (o : L0_3_13_1_s1.Output) : Prop := 
  o.deleted = true ↔ 
  ∃ e ∈ i.entries, i.selected.getD e = e ∧ 
  o.entries = i.entries.filter (fun e' => e' ≠ e)

def Entry_pre_3_13_3_s1 (i : L0_3_13_3_s1.Input) : Prop := i.selectedId ≠ 0 ∧ ∃ e ∈ i.entries, e.id = i.selectedId
def Entry_post_3_13_3_s1 (i : L0_3_13_3_s1.Input) (o : L0_3_13_3_s1.Output) : Prop := o.deleted = true ↔ i.selectedId ≠ 0 ∧ ∃ e ∈ i.entries, e.id = i.selectedId

def Entry_pre_3_21_1_s3 (i : L0_3_21_1_s3.Input) : Prop := true
def Entry_post_3_21_1_s3 (i : L0_3_21_1_s3.Input) (o : L0_3_21_1_s3.Output) : Prop := 
  ∀ e ∈ o.entries, 
    (e.title.contains "TAN" = true) ∧
    (e.title = i.title ∨ e.title.contains "TAN" = true)

def Entry_pre_3_21_1_s4 (i : L0_3_21_1_s4.Input) : Prop := true
def Entry_post_3_21_1_s4 (i : L0_3_21_1_s4.Input) (o : L0_3_21_1_s4.Output) : Prop :=
  o.entry.title   = i.entry.title   ∧
  o.entry.username= i.entry.username∧
  o.entry.url     = i.entry.url     ∧
  o.entry.notes   = i.entry.notes ++ i.newNotes

def Entry_pre_3_3_1_s1 (i : L0_3_3_1_s1.Input) : Prop := i.entries.Nodup ∧ i.groups.Nodup
def Entry_post_3_3_1_s1 (i : L0_3_3_1_s1.Input) (o : L0_3_3_1_s1.Output) : Prop := 
  o.entries = i.entries ∧ o.groups = i.groups ∧ 
  (o.entries.length = i.entries.length ∧ o.groups.length = i.groups.length)

def Entry_pre_3_4_1_s4 (i : L0_3_4_1_s4.Input) : Prop := True
def Entry_post_3_4_1_s4 (i : L0_3_4_1_s4.Input) (o : L0_3_4_1_s4.Output) : Prop :=
  o.selectedEntries = i.entries.filter (fun e => 
    e.passwordGroup ≠ "" ∨ e.groupTree ≠ "" ∨ e.title ≠ "" ∨ e.username ≠ "" ∨
    e.password ≠ "" ∨ e.url ≠ "" ∨ e.notes ≠ "" ∨ 0 < e.creationTime ∨
    0 < e.lastAccess ∨ 0 < e.lastModification ∨ 0 < e.expires ∨
    e.icon ≠ "" ∨ e.uuid ≠ "" ∨ e.attachment ≠ "")

def Entry_pre_3_6_1_s3 (i : L0_3_6_1_s3.Input) : Prop := i.name ≠ ""
def Entry_post_3_6_1_s3 (i : L0_3_6_1_s3.Input) (o : L0_3_6_1_s3.Output) : Prop := 
  o.name = i.name ∧ 
  (o.entries.length = i.entries.length ∧ 
   ∀ j ∈ o.entries, ∃ k ∈ i.entries, j = k)

/-- Component Entry: owns 3.10.1/S1, 3.10.1/S6, 3.10.3/R11, 3.11.1/S1, 3.11.1/S2, 3.13.1/S1, 3.13.3/S1, 3.21.1/S3, 3.21.1/S4, 3.3.1/S1, 3.4.1/S4, 3.6.1/S3. -/
def EntryContract : Contract EntrySysMsg EntrySysMsg where
  pre := fun m => match m with
    | .req_2_5_i4 i => L0_2_5_i4.Spec.pre i
    | .req_3_10_1_s1 i => Entry_pre_3_10_1_s1 i
    | .req_3_10_1_s6 i => Entry_pre_3_10_1_s6 i
    | .req_3_10_3_r11 i => Entry_pre_3_10_3_r11 i
    | .req_3_11_1_s1 i => Entry_pre_3_11_1_s1 i
    | .req_3_11_1_s2 i => Entry_pre_3_11_1_s2 i
    | .req_3_11_1_s5 i => L0_3_11_1_s5.Spec.pre i
    | .req_3_11_3_r15 i => L0_3_11_3_r15.Spec.pre i
    | .req_3_13_1_s1 i => Entry_pre_3_13_1_s1 i
    | .req_3_13_3_s1 i => Entry_pre_3_13_3_s1 i
    | .req_3_21_1_s3 i => Entry_pre_3_21_1_s3 i
    | .req_3_21_1_s4 i => Entry_pre_3_21_1_s4 i
    | .req_3_3_1_s1 i => Entry_pre_3_3_1_s1 i
    | .req_3_4_1_s4 i => Entry_pre_3_4_1_s4 i
    | .req_3_6_1_s2 i => L0_3_6_1_s2.Spec.pre i
    | .req_3_6_1_s3 i => Entry_pre_3_6_1_s3 i
    | .req_3_9_1_s3 i => L0_3_9_1_s3.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_10_1_s1 i => ∃ o, m' = .res_3_10_1_s1 o ∧ Entry_post_3_10_1_s1 i o
    | .req_3_10_1_s6 i => ∃ o, m' = .res_3_10_1_s6 o ∧ Entry_post_3_10_1_s6 i o
    | .req_3_10_3_r11 i => ∃ o, m' = .res_3_10_3_r11 o ∧ Entry_post_3_10_3_r11 i o
    | .req_3_11_1_s1 i => ∃ o, m' = .res_3_11_1_s1 o ∧ Entry_post_3_11_1_s1 i o
    | .req_3_11_1_s2 i => ∃ o, m' = .res_3_11_1_s2 o ∧ Entry_post_3_11_1_s2 i o
    | .req_3_13_1_s1 i => ∃ o, m' = .res_3_13_1_s1 o ∧ Entry_post_3_13_1_s1 i o
    | .req_3_13_3_s1 i => ∃ o, m' = .res_3_13_3_s1 o ∧ Entry_post_3_13_3_s1 i o
    | .req_3_21_1_s3 i => ∃ o, m' = .res_3_21_1_s3 o ∧ Entry_post_3_21_1_s3 i o
    | .req_3_21_1_s4 i => ∃ o, m' = .res_3_21_1_s4 o ∧ Entry_post_3_21_1_s4 i o
    | .req_3_3_1_s1 i => ∃ o, m' = .res_3_3_1_s1 o ∧ Entry_post_3_3_1_s1 i o
    | .req_3_4_1_s4 i => ∃ o, m' = .res_3_4_1_s4 o ∧ Entry_post_3_4_1_s4 i o
    | .req_3_6_1_s3 i => ∃ o, m' = .res_3_6_1_s3 o ∧ Entry_post_3_6_1_s3 i o
    | _ => m' = m

theorem trace_pre_Entry_3_10_1_s1 : ∀ i : L0_3_10_1_s1.Input, L0_3_10_1_s1.Spec.pre i → Entry_pre_3_10_1_s1 i := by
  intros
  first
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_10_1_s1 Entry_post_3_10_1_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_10_1_s1 : ∀ (i : L0_3_10_1_s1.Input) (o : L0_3_10_1_s1.Output), L0_3_10_1_s1.Spec.pre i → Entry_post_3_10_1_s1 i o → L0_3_10_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_10_1_s1 Entry_post_3_10_1_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, L0_3_10_1_s1.Spec, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_10_1_s6 : ∀ i : L0_3_10_1_s6.Input, L0_3_10_1_s6.Spec.pre i → Entry_pre_3_10_1_s6 i := by
  intros
  first
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_10_1_s6 Entry_post_3_10_1_s6 at *; simp_all; done)
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_10_1_s6 : ∀ (i : L0_3_10_1_s6.Input) (o : L0_3_10_1_s6.Output), L0_3_10_1_s6.Spec.pre i → Entry_post_3_10_1_s6 i o → L0_3_10_1_s6.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_10_1_s6 Entry_post_3_10_1_s6 at *; simp_all; done)
  | (simp_all [Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, L0_3_10_1_s6.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_10_3_r11 : ∀ i : L0_3_10_3_r11.Input, L0_3_10_3_r11.Spec.pre i → Entry_pre_3_10_3_r11 i := by
  intros
  first
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_10_3_r11 Entry_post_3_10_3_r11 at *; simp_all; done)
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_10_3_r11 : ∀ (i : L0_3_10_3_r11.Input) (o : L0_3_10_3_r11.Output), L0_3_10_3_r11.Spec.pre i → Entry_post_3_10_3_r11 i o → L0_3_10_3_r11.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_10_3_r11 Entry_post_3_10_3_r11 at *; simp_all; done)
  | (simp_all [Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, L0_3_10_3_r11.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_11_1_s1 : ∀ i : L0_3_11_1_s1.Input, L0_3_11_1_s1.Spec.pre i → Entry_pre_3_11_1_s1 i := by
  intros
  first
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_11_1_s1 Entry_post_3_11_1_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_11_1_s1 : ∀ (i : L0_3_11_1_s1.Input) (o : L0_3_11_1_s1.Output), L0_3_11_1_s1.Spec.pre i → Entry_post_3_11_1_s1 i o → L0_3_11_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_11_1_s1 Entry_post_3_11_1_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, L0_3_11_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_11_1_s2 : ∀ i : L0_3_11_1_s2.Input, L0_3_11_1_s2.Spec.pre i → Entry_pre_3_11_1_s2 i := by
  intros
  first
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_11_1_s2 Entry_post_3_11_1_s2 at *; simp_all; done)
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_11_1_s2 : ∀ (i : L0_3_11_1_s2.Input) (o : L0_3_11_1_s2.Output), L0_3_11_1_s2.Spec.pre i → Entry_post_3_11_1_s2 i o → L0_3_11_1_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_11_1_s2 Entry_post_3_11_1_s2 at *; simp_all; done)
  | (simp_all [Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, L0_3_11_1_s2.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_13_1_s1 : ∀ i : L0_3_13_1_s1.Input, L0_3_13_1_s1.Spec.pre i → Entry_pre_3_13_1_s1 i := by
  intros
  first
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_13_1_s1 Entry_post_3_13_1_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_13_1_s1 : ∀ (i : L0_3_13_1_s1.Input) (o : L0_3_13_1_s1.Output), L0_3_13_1_s1.Spec.pre i → Entry_post_3_13_1_s1 i o → L0_3_13_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_13_1_s1 Entry_post_3_13_1_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, L0_3_13_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_13_3_s1 : ∀ i : L0_3_13_3_s1.Input, L0_3_13_3_s1.Spec.pre i → Entry_pre_3_13_3_s1 i := by
  intros
  first
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_13_3_s1 Entry_post_3_13_3_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_13_3_s1 : ∀ (i : L0_3_13_3_s1.Input) (o : L0_3_13_3_s1.Output), L0_3_13_3_s1.Spec.pre i → Entry_post_3_13_3_s1 i o → L0_3_13_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_13_3_s1 Entry_post_3_13_3_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, L0_3_13_3_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_21_1_s3 : ∀ i : L0_3_21_1_s3.Input, L0_3_21_1_s3.Spec.pre i → Entry_pre_3_21_1_s3 i := by
  intros
  first
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_21_1_s3 Entry_post_3_21_1_s3 at *; simp_all; done)
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_21_1_s3 : ∀ (i : L0_3_21_1_s3.Input) (o : L0_3_21_1_s3.Output), L0_3_21_1_s3.Spec.pre i → Entry_post_3_21_1_s3 i o → L0_3_21_1_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_21_1_s3 Entry_post_3_21_1_s3 at *; simp_all; done)
  | (simp_all [Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, L0_3_21_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_21_1_s4 : ∀ i : L0_3_21_1_s4.Input, L0_3_21_1_s4.Spec.pre i → Entry_pre_3_21_1_s4 i := by
  intros
  first
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_21_1_s4 Entry_post_3_21_1_s4 at *; simp_all; done)
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_21_1_s4 : ∀ (i : L0_3_21_1_s4.Input) (o : L0_3_21_1_s4.Output), L0_3_21_1_s4.Spec.pre i → Entry_post_3_21_1_s4 i o → L0_3_21_1_s4.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_21_1_s4 Entry_post_3_21_1_s4 at *; simp_all; done)
  | (simp_all [Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, L0_3_21_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_3_1_s1 : ∀ i : L0_3_3_1_s1.Input, L0_3_3_1_s1.Spec.pre i → Entry_pre_3_3_1_s1 i := by
  intros
  first
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_3_1_s1 Entry_post_3_3_1_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_3_1_s1 : ∀ (i : L0_3_3_1_s1.Input) (o : L0_3_3_1_s1.Output), L0_3_3_1_s1.Spec.pre i → Entry_post_3_3_1_s1 i o → L0_3_3_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_3_1_s1 Entry_post_3_3_1_s1 at *; simp_all; done)
  | (simp_all [Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, L0_3_3_1_s1.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_4_1_s4 : ∀ i : L0_3_4_1_s4.Input, L0_3_4_1_s4.Spec.pre i → Entry_pre_3_4_1_s4 i := by
  intros
  first
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_4_1_s4 Entry_post_3_4_1_s4 at *; simp_all; done)
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_post_Entry_3_4_1_s4 : ∀ (i : L0_3_4_1_s4.Input) (o : L0_3_4_1_s4.Output), L0_3_4_1_s4.Spec.pre i → Entry_post_3_4_1_s4 i o → L0_3_4_1_s4.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; done)
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; omega)
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; decide)
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3]; grind)
  | (unfold Entry_pre_3_4_1_s4 Entry_post_3_4_1_s4 at *; simp_all; done)
  | (simp_all [Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4, L0_3_4_1_s4.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3])

theorem trace_pre_Entry_3_6_1_s3 : ∀ i : L0_3_6_1_s3.Input, L0_3_6_1_s3.Spec.pre i → Entry_pre_3_6_1_s3 i := by
  intros
  first
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4]; done)
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4]; omega)
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4]; decide)
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4]; grind)
  | (unfold Entry_pre_3_6_1_s3 Entry_post_3_6_1_s3 at *; simp_all; done)
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4])

theorem trace_post_Entry_3_6_1_s3 : ∀ (i : L0_3_6_1_s3.Input) (o : L0_3_6_1_s3.Output), L0_3_6_1_s3.Spec.pre i → Entry_post_3_6_1_s3 i o → L0_3_6_1_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4]; done)
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4]; omega)
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4]; decide)
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4]; grind)
  | (unfold Entry_pre_3_6_1_s3 Entry_post_3_6_1_s3 at *; simp_all; done)
  | (simp_all [Entry_pre_3_6_1_s3, Entry_post_3_6_1_s3, L0_3_6_1_s3.Spec, Entry_pre_3_10_1_s1, Entry_post_3_10_1_s1, Entry_pre_3_10_1_s6, Entry_post_3_10_1_s6, Entry_pre_3_10_3_r11, Entry_post_3_10_3_r11, Entry_pre_3_11_1_s1, Entry_post_3_11_1_s1, Entry_pre_3_11_1_s2, Entry_post_3_11_1_s2, Entry_pre_3_13_1_s1, Entry_post_3_13_1_s1, Entry_pre_3_13_3_s1, Entry_post_3_13_3_s1, Entry_pre_3_21_1_s3, Entry_post_3_21_1_s3, Entry_pre_3_21_1_s4, Entry_post_3_21_1_s4, Entry_pre_3_3_1_s1, Entry_post_3_3_1_s1, Entry_pre_3_4_1_s4, Entry_post_3_4_1_s4])

-- ===== component Password =====

def Password_pre_2_5_i4 (i : L0_2_5_i4.Input) : Prop := i.active
def Password_post_2_5_i4 (i : L0_2_5_i4.Input) (o : L0_2_5_i4.Output) : Prop := 
  o.active = i.active ∧ (o.passwords.length = i.passwords.length ∧ ∀ p ∈ o.passwords, p ≠ "")

def Password_pre_3_11_1_s5 (i : L0_3_11_1_s5.Input) : Prop := True
def Password_post_3_11_1_s5 (i : L0_3_11_1_s5.Input) (o : L0_3_11_1_s5.Output) : Prop :=
  i.group    = o.group    ∧
  i.title    = o.title    ∧
  i.username = o.username ∧
  i.password = o.password ∧
  i.url      = o.url      ∧
  i.notes    = o.notes    ∧
  i.expirationDate = o.expirationDate ∧
  i.attachmentFile = o.attachmentFile

def Password_pre_3_11_3_r15 (i : L0_3_11_3_r15.Input) : Prop := True
def Password_post_3_11_3_r15 (i : L0_3_11_3_r15.Input) (o : L0_3_11_3_r15.Output) : Prop := 
  o.password = i.password ∧
  (if i.changeRepeatPassword then
     o.repeatPassword = i.password
   else
     o.repeatPassword = i.repeatPassword)

def Password_pre_3_6_1_s2 (i : L0_3_6_1_s2.Input) : Prop := i.name ≠ ""
def Password_post_3_6_1_s2 (i : L0_3_6_1_s2.Input) (o : L0_3_6_1_s2.Output) : Prop := o.name = i.name ∧ (o.parent = i.parent ∨ (o.parent = none ∧ i.parent.isSome))

def Password_pre_3_9_1_s3 (i : L0_3_9_1_s3.Input) : Prop := True
def Password_post_3_9_1_s3 (i : L0_3_9_1_s3.Input) (o : L0_3_9_1_s3.Output) : Prop := 
  (∀ r ∈ o.results, 
    (i.title.isSome → r = "title") ∧
    (i.username.isSome → r = "username") ∧
    (i.password.isSome → r = "password") ∧
    (i.url.isSome → r = "url") ∧
    (i.notes.isSome → r = "notes") ∧
    (i.groupName.isSome → r = "group name")) ∧
  (o.results = [] ↔ i.title.isNone ∧ i.username.isNone ∧ i.password.isNone ∧ i.url.isNone ∧ i.notes.isNone ∧ i.groupName.isNone)

/-- Component Password: owns 2.5/I4, 3.11.1/S5, 3.11.3/R15, 3.6.1/S2, 3.9.1/S3. -/
def PasswordContract : Contract EntrySysMsg EntrySysMsg where
  pre := fun m => match m with
    | .req_2_5_i4 i => Password_pre_2_5_i4 i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_1_s6 i => L0_3_10_1_s6.Spec.pre i
    | .req_3_10_3_r11 i => L0_3_10_3_r11.Spec.pre i
    | .req_3_11_1_s1 i => L0_3_11_1_s1.Spec.pre i
    | .req_3_11_1_s2 i => L0_3_11_1_s2.Spec.pre i
    | .req_3_11_1_s5 i => Password_pre_3_11_1_s5 i
    | .req_3_11_3_r15 i => Password_pre_3_11_3_r15 i
    | .req_3_13_1_s1 i => L0_3_13_1_s1.Spec.pre i
    | .req_3_13_3_s1 i => L0_3_13_3_s1.Spec.pre i
    | .req_3_21_1_s3 i => L0_3_21_1_s3.Spec.pre i
    | .req_3_21_1_s4 i => L0_3_21_1_s4.Spec.pre i
    | .req_3_3_1_s1 i => L0_3_3_1_s1.Spec.pre i
    | .req_3_4_1_s4 i => L0_3_4_1_s4.Spec.pre i
    | .req_3_6_1_s2 i => Password_pre_3_6_1_s2 i
    | .req_3_6_1_s3 i => L0_3_6_1_s3.Spec.pre i
    | .req_3_9_1_s3 i => Password_pre_3_9_1_s3 i
    | _ => True
  post := fun m m' => match m with
    | .req_2_5_i4 i => ∃ o, m' = .res_2_5_i4 o ∧ Password_post_2_5_i4 i o
    | .req_3_11_1_s5 i => ∃ o, m' = .res_3_11_1_s5 o ∧ Password_post_3_11_1_s5 i o
    | .req_3_11_3_r15 i => ∃ o, m' = .res_3_11_3_r15 o ∧ Password_post_3_11_3_r15 i o
    | .req_3_6_1_s2 i => ∃ o, m' = .res_3_6_1_s2 o ∧ Password_post_3_6_1_s2 i o
    | .req_3_9_1_s3 i => ∃ o, m' = .res_3_9_1_s3 o ∧ Password_post_3_9_1_s3 i o
    | _ => m' = m

theorem trace_pre_Password_2_5_i4 : ∀ i : L0_2_5_i4.Input, L0_2_5_i4.Spec.pre i → Password_pre_2_5_i4 i := by
  intros
  first
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; done)
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; omega)
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; decide)
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; grind)
  | (unfold Password_pre_2_5_i4 Password_post_2_5_i4 at *; simp_all; done)
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3])

theorem trace_post_Password_2_5_i4 : ∀ (i : L0_2_5_i4.Input) (o : L0_2_5_i4.Output), L0_2_5_i4.Spec.pre i → Password_post_2_5_i4 i o → L0_2_5_i4.Spec.post i o := by
  intros
  first
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; done)
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; omega)
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; decide)
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; grind)
  | (unfold Password_pre_2_5_i4 Password_post_2_5_i4 at *; simp_all; done)
  | (simp_all [Password_pre_2_5_i4, Password_post_2_5_i4, L0_2_5_i4.Spec, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3])

theorem trace_pre_Password_3_11_1_s5 : ∀ i : L0_3_11_1_s5.Input, L0_3_11_1_s5.Spec.pre i → Password_pre_3_11_1_s5 i := by
  intros
  first
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; done)
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; omega)
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; decide)
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; grind)
  | (unfold Password_pre_3_11_1_s5 Password_post_3_11_1_s5 at *; simp_all; done)
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3])

theorem trace_post_Password_3_11_1_s5 : ∀ (i : L0_3_11_1_s5.Input) (o : L0_3_11_1_s5.Output), L0_3_11_1_s5.Spec.pre i → Password_post_3_11_1_s5 i o → L0_3_11_1_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; done)
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; omega)
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; decide)
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; grind)
  | (unfold Password_pre_3_11_1_s5 Password_post_3_11_1_s5 at *; simp_all; done)
  | (simp_all [Password_pre_3_11_1_s5, Password_post_3_11_1_s5, L0_3_11_1_s5.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3])

theorem trace_pre_Password_3_11_3_r15 : ∀ i : L0_3_11_3_r15.Input, L0_3_11_3_r15.Spec.pre i → Password_pre_3_11_3_r15 i := by
  intros
  first
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; done)
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; omega)
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; decide)
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; grind)
  | (unfold Password_pre_3_11_3_r15 Password_post_3_11_3_r15 at *; simp_all; done)
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3])

theorem trace_post_Password_3_11_3_r15 : ∀ (i : L0_3_11_3_r15.Input) (o : L0_3_11_3_r15.Output), L0_3_11_3_r15.Spec.pre i → Password_post_3_11_3_r15 i o → L0_3_11_3_r15.Spec.post i o := by
  intros
  first
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; done)
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; omega)
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; decide)
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; grind)
  | (unfold Password_pre_3_11_3_r15 Password_post_3_11_3_r15 at *; simp_all; done)
  | (simp_all [Password_pre_3_11_3_r15, Password_post_3_11_3_r15, L0_3_11_3_r15.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_6_1_s2, Password_post_3_6_1_s2, Password_pre_3_9_1_s3, Password_post_3_9_1_s3])

theorem trace_pre_Password_3_6_1_s2 : ∀ i : L0_3_6_1_s2.Input, L0_3_6_1_s2.Spec.pre i → Password_pre_3_6_1_s2 i := by
  intros
  first
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; done)
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; omega)
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; decide)
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; grind)
  | (unfold Password_pre_3_6_1_s2 Password_post_3_6_1_s2 at *; simp_all; done)
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3])

theorem trace_post_Password_3_6_1_s2 : ∀ (i : L0_3_6_1_s2.Input) (o : L0_3_6_1_s2.Output), L0_3_6_1_s2.Spec.pre i → Password_post_3_6_1_s2 i o → L0_3_6_1_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; done)
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; omega)
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; decide)
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3]; grind)
  | (unfold Password_pre_3_6_1_s2 Password_post_3_6_1_s2 at *; simp_all; done)
  | (simp_all [Password_pre_3_6_1_s2, Password_post_3_6_1_s2, L0_3_6_1_s2.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_9_1_s3, Password_post_3_9_1_s3])

theorem trace_pre_Password_3_9_1_s3 : ∀ i : L0_3_9_1_s3.Input, L0_3_9_1_s3.Spec.pre i → Password_pre_3_9_1_s3 i := by
  intros
  first
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2]; done)
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2]; omega)
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2]; decide)
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2]; grind)
  | (unfold Password_pre_3_9_1_s3 Password_post_3_9_1_s3 at *; simp_all; done)
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2])

theorem trace_post_Password_3_9_1_s3 : ∀ (i : L0_3_9_1_s3.Input) (o : L0_3_9_1_s3.Output), L0_3_9_1_s3.Spec.pre i → Password_post_3_9_1_s3 i o → L0_3_9_1_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2]; done)
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2]; omega)
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2]; decide)
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2]; grind)
  | (unfold Password_pre_3_9_1_s3 Password_post_3_9_1_s3 at *; simp_all; done)
  | (simp_all [Password_pre_3_9_1_s3, Password_post_3_9_1_s3, L0_3_9_1_s3.Spec, Password_pre_2_5_i4, Password_post_2_5_i4, Password_pre_3_11_1_s5, Password_post_3_11_1_s5, Password_pre_3_11_3_r15, Password_post_3_11_3_r15, Password_pre_3_6_1_s2, Password_post_3_6_1_s2])

theorem po1_Entry_Password : Contract.Compatible EntryContract PasswordContract := by
  intro m m' hpre hpost
  cases m with
  | req_2_5_i4 i => cases hpost; exact trace_pre_Password_2_5_i4 i hpre
  | res_2_5_i4 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_1_s6 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_10_1_s6 o => cases hpost; exact trivial
  | req_3_10_3_r11 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_10_3_r11 o => cases hpost; exact trivial
  | req_3_11_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_11_1_s1 o => cases hpost; exact trivial
  | req_3_11_1_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_11_1_s2 o => cases hpost; exact trivial
  | req_3_11_1_s5 i => cases hpost; exact trace_pre_Password_3_11_1_s5 i hpre
  | res_3_11_1_s5 o => cases hpost; exact trivial
  | req_3_11_3_r15 i => cases hpost; exact trace_pre_Password_3_11_3_r15 i hpre
  | res_3_11_3_r15 o => cases hpost; exact trivial
  | req_3_13_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_13_1_s1 o => cases hpost; exact trivial
  | req_3_13_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_13_3_s1 o => cases hpost; exact trivial
  | req_3_21_1_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_21_1_s3 o => cases hpost; exact trivial
  | req_3_21_1_s4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_21_1_s4 o => cases hpost; exact trivial
  | req_3_3_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_1_s1 o => cases hpost; exact trivial
  | req_3_4_1_s4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_4_1_s4 o => cases hpost; exact trivial
  | req_3_6_1_s2 i => cases hpost; exact trace_pre_Password_3_6_1_s2 i hpre
  | res_3_6_1_s2 o => cases hpost; exact trivial
  | req_3_6_1_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_6_1_s3 o => cases hpost; exact trivial
  | req_3_9_1_s3 i => cases hpost; exact trace_pre_Password_3_9_1_s3 i hpre
  | res_3_9_1_s3 o => cases hpost; exact trivial

theorem po2_EntrySys : Contract.Refines ((EntryContract).seq PasswordContract) EntrySysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_2_5_i4 i => exact h
    | res_2_5_i4 o => cases h
    | req_3_10_1_s1 i => exact trace_pre_Entry_3_10_1_s1 i h
    | res_3_10_1_s1 o => cases h
    | req_3_10_1_s6 i => exact trace_pre_Entry_3_10_1_s6 i h
    | res_3_10_1_s6 o => cases h
    | req_3_10_3_r11 i => exact trace_pre_Entry_3_10_3_r11 i h
    | res_3_10_3_r11 o => cases h
    | req_3_11_1_s1 i => exact trace_pre_Entry_3_11_1_s1 i h
    | res_3_11_1_s1 o => cases h
    | req_3_11_1_s2 i => exact trace_pre_Entry_3_11_1_s2 i h
    | res_3_11_1_s2 o => cases h
    | req_3_11_1_s5 i => exact h
    | res_3_11_1_s5 o => cases h
    | req_3_11_3_r15 i => exact h
    | res_3_11_3_r15 o => cases h
    | req_3_13_1_s1 i => exact trace_pre_Entry_3_13_1_s1 i h
    | res_3_13_1_s1 o => cases h
    | req_3_13_3_s1 i => exact trace_pre_Entry_3_13_3_s1 i h
    | res_3_13_3_s1 o => cases h
    | req_3_21_1_s3 i => exact trace_pre_Entry_3_21_1_s3 i h
    | res_3_21_1_s3 o => cases h
    | req_3_21_1_s4 i => exact trace_pre_Entry_3_21_1_s4 i h
    | res_3_21_1_s4 o => cases h
    | req_3_3_1_s1 i => exact trace_pre_Entry_3_3_1_s1 i h
    | res_3_3_1_s1 o => cases h
    | req_3_4_1_s4 i => exact trace_pre_Entry_3_4_1_s4 i h
    | res_3_4_1_s4 o => cases h
    | req_3_6_1_s2 i => exact h
    | res_3_6_1_s2 o => cases h
    | req_3_6_1_s3 i => exact trace_pre_Entry_3_6_1_s3 i h
    | res_3_6_1_s3 o => cases h
    | req_3_9_1_s3 i => exact h
    | res_3_9_1_s3 o => cases h
  · intro m z hpre h
    obtain ⟨y1, h1, h2⟩ := h
    cases m with
    | req_2_5_i4 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_Password_2_5_i4 i o hpre h2⟩
    | res_2_5_i4 o => cases hpre
    | req_3_10_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_10_1_s1 i o hpre h1⟩
    | res_3_10_1_s1 o => cases hpre
    | req_3_10_1_s6 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_10_1_s6 i o hpre h1⟩
    | res_3_10_1_s6 o => cases hpre
    | req_3_10_3_r11 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_10_3_r11 i o hpre h1⟩
    | res_3_10_3_r11 o => cases hpre
    | req_3_11_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_11_1_s1 i o hpre h1⟩
    | res_3_11_1_s1 o => cases hpre
    | req_3_11_1_s2 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_11_1_s2 i o hpre h1⟩
    | res_3_11_1_s2 o => cases hpre
    | req_3_11_1_s5 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_Password_3_11_1_s5 i o hpre h2⟩
    | res_3_11_1_s5 o => cases hpre
    | req_3_11_3_r15 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_Password_3_11_3_r15 i o hpre h2⟩
    | res_3_11_3_r15 o => cases hpre
    | req_3_13_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_13_1_s1 i o hpre h1⟩
    | res_3_13_1_s1 o => cases hpre
    | req_3_13_3_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_13_3_s1 i o hpre h1⟩
    | res_3_13_3_s1 o => cases hpre
    | req_3_21_1_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_21_1_s3 i o hpre h1⟩
    | res_3_21_1_s3 o => cases hpre
    | req_3_21_1_s4 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_21_1_s4 i o hpre h1⟩
    | res_3_21_1_s4 o => cases hpre
    | req_3_3_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_3_1_s1 i o hpre h1⟩
    | res_3_3_1_s1 o => cases hpre
    | req_3_4_1_s4 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_4_1_s4 i o hpre h1⟩
    | res_3_4_1_s4 o => cases hpre
    | req_3_6_1_s2 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_Password_3_6_1_s2 i o hpre h2⟩
    | res_3_6_1_s2 o => cases hpre
    | req_3_6_1_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Entry_3_6_1_s3 i o hpre h1⟩
    | res_3_6_1_s3 o => cases hpre
    | req_3_9_1_s3 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_Password_3_9_1_s3 i o hpre h2⟩
    | res_3_9_1_s3 o => cases hpre

theorem system_sound_EntrySys {f1 : EntrySysMsg → EntrySysMsg} {f2 : EntrySysMsg → EntrySysMsg}
    (h1 : EntryContract.Satisfies f1)
    (h2 : PasswordContract.Satisfies f2) :
    EntrySysSystemSpec.Satisfies (f2 ∘ f1) :=
  Contract.system_sound po1_Entry_Password po2_EntrySys h1 h2
