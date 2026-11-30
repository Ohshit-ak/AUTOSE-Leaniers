import ContractForge
open ContractForge

-- 3.4.1/S4: More specifically fields that can be selected for printing are: Backup entries, which contain entries in the back up group, password groups, group tree, title, username, password, URL, notes, creation time, last access, last modification, expires, icon, UUID and attachment.

-- L0 spec

structure BackupEntry where
  title       : String
  username    : String
  password    : String
  url         : String
  notes       : String
  creationTime: Nat
  lastAccess  : Nat
  lastModified: Nat
  expires     : Nat
  icon        : String
  uuid        : String
  attachment  : Option String
  deriving DecidableEq, Repr

structure Input where
  entries : List BackupEntry
  deriving DecidableEq, Repr

structure Output where
  selectedFields : List String
  entries        : List BackupEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.entries.Nodup
  post := fun i o => 
    (∀ f ∈ o.selectedFields, f = "Backup entries" ∨
                              f = "Password groups" ∨
                              f = "Group tree" ∨
                              f = "Title" ∨
                              f = "Username" ∨
                              f = "Password" ∨
                              f = "URL" ∨
                              f = "Notes" ∨
                              f = "Creation time" ∨
                              f = "Last access" ∨
                              f = "Last modification" ∨
                              f = "Expires" ∨
                              f = "Icon" ∨
                              f = "UUID" ∨
                              f = "Attachment") ∧
    (o.entries.length = i.entries.length) ∧
    (∀ e ∈ i.entries, o.entries.contains e = true) ∧
    (o.selectedFields.length > 0) ∧
    (o.selectedFields.length ≤ 13) ∧
    (o.selectedFields.length = 13 → o.entries.length = 0)

example : Spec.pre { entries := [{ title := "A1", username := "user1", password := "pass1", url := "url1", notes := "notes1", creationTime := 1, lastAccess := 2, lastModified := 3, expires := 4, icon := "icon1", uuid := "uuid1", attachment := some "attachment1" }]
} ∧ Spec.post { entries := [{ title := "A1", username := "user1", password := "pass1", url := "url1", notes := "notes1", creationTime := 1, lastAccess := 2, lastModified := 3, expires := 4, icon := "icon1", uuid := "uuid1", attachment := some "attachment1" }]
} { selectedFields := ["Title", "Username", "Password", "URL", "Notes", "Creation time", "Last access", "Last modification", "Expires", "Icon", "UUID", "Attachment"], entries := [{ title := "A1", username := "user1", password := "pass1", url := "url1", notes := "notes1", creationTime := 1, lastAccess := 2, lastModified := 3, expires := 4, icon := "icon1", uuid := "uuid1", attachment := some "attachment1" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { selectedFields := ["Title", "Username", "Password", "URL", "Notes", "Creation time", "Last access", "Last modification", "Expires", "Icon", "UUID", "Attachment"],
    entries := x.entries }
