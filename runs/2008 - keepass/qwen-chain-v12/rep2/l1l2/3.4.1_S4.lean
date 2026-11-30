import ContractForge
open ContractForge

-- 3.4.1/S4: More specifically fields that can be selected for printing are: Backup entries, which contain entries in the back up group, password groups, group tree, title, username, password, URL, notes, creation time, last access, last modification, expires, icon, UUID and attachment.

-- L0 spec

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
  selected : List BackupEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.selected.length ≤ i.entries.length ∧
                     (∀ e ∈ o.selected, e ∈ i.entries ∧
                      (e.passwordGroup ≠ "" ∨ e.groupTree ≠ "" ∨ e.title ≠ "" ∨ e.username ≠ "" ∨
                       e.password ≠ "" ∨ e.url ≠ "" ∨ e.notes ≠ "" ∨ e.creationTime ≠ 0 ∨
                       e.lastAccess ≠ 0 ∨ e.lastModification ≠ 0 ∨ e.expires ≠ 0 ∨
                       e.icon ≠ "" ∨ e.uuid ≠ "" ∨ e.attachment ≠ "")) ∧
                     (o.selected = [] → i.entries.length = 0)

example : Spec.pre { entries := [{ passwordGroup := "grp1", groupTree := "tree1", title := "title1", username := "user1", password := "pass1", url := "url1", notes := "notes1", creationTime := 1, lastAccess := 2, lastModification := 3, expires := 4, icon := "icon1", uuid := "uuid1", attachment := "att1" }] } ∧
          Spec.post { entries := [{ passwordGroup := "grp1", groupTree := "tree1", title := "title1", username := "user1", password := "pass1", url := "url1", notes := "notes1", creationTime := 1, lastAccess := 2, lastModification := 3, expires := 4, icon := "icon1", uuid := "uuid1", attachment := "att1" }] }
                    { selected := [{ passwordGroup := "grp1", groupTree := "tree1", title := "title1", username := "user1", password := "pass1", url := "url1", notes := "notes1", creationTime := 1, lastAccess := 2, lastModification := 3, expires := 4, icon := "icon1", uuid := "uuid1", attachment := "att1" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { selected := if x.entries.length = 0 then [] else
                (x.entries.filter (fun e => e.passwordGroup ≠ "" ∨ e.groupTree ≠ "" ∨ e.title ≠ "" ∨ e.username ≠ "" ∨
                                             e.password ≠ "" ∨ e.url ≠ "" ∨ e.notes ≠ "" ∨ e.creationTime ≠ 0 ∨
                                             e.lastAccess ≠ 0 ∨ e.lastModification ≠ 0 ∨ e.expires ≠ 0 ∨
                                             e.icon ≠ "" ∨ e.uuid ≠ "" ∨ e.attachment ≠ "")).take x.entries.length }
