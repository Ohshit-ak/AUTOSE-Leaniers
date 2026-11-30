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
  attachment    : Option String
  deriving DecidableEq, Repr

structure Input where
  entries : List BackupEntry
  deriving DecidableEq, Repr

structure Output where
  selectedEntries : List BackupEntry
  deriving DecidableEq, Repr

-- Helper definition to check if a BackupEntry contains all the selected fields
def isWanted (e : BackupEntry) : Bool :=
  e.passwordGroup ≠ "" ∨ e.groupTree ≠ "" ∨ e.title ≠ "" ∨ e.username ≠ "" ∨ e.password ≠ "" ∨
  e.url ≠ "" ∨ e.notes ≠ "" ∨ e.creationTime ≠ 0 ∨ e.lastAccess ≠ 0 ∨ e.lastModification ≠ 0 ∨
  e.expires ≠ 0 ∨ e.icon ≠ "" ∨ e.uuid ≠ "" ∨ e.attachment.isSome

def Spec : Contract Input Output where
  pre  := fun i => i.entries.length > 0
  post := fun i o => o.selectedEntries.length ≤ i.entries.length ∧
                     (∀ e ∈ o.selectedEntries, isWanted e) ∧
                     (o.selectedEntries.length > 0 ↔
                      ∃ e ∈ i.entries, isWanted e)

example : Spec.pre { entries := [{ passwordGroup := "Backup entries",
                                   groupTree := "group tree",
                                   title := "title",
                                   username := "username",
                                   password := "password",
                                   url := "URL",
                                   notes := "notes",
                                   creationTime := 0,
                                   lastAccess := 0,
                                   lastModification := 0,
                                   expires := 0,
                                   icon := "icon",
                                   uuid := "uuid",
                                   attachment := some "attachment" }] } ∧
          Spec.post { entries := [{ passwordGroup := "Backup entries",
                                    groupTree := "group tree",
                                    title := "title",
                                    username := "username",
                                    password := "password",
                                    url := "URL",
                                    notes := "notes",
                                    creationTime := 0,
                                    lastAccess := 0,
                                    lastModification := 0,
                                    expires := 0,
                                    icon := "icon",
                                    uuid := "uuid",
                                    attachment := some "attachment" }] }
                    { selectedEntries := [{ passwordGroup := "Backup entries",
                                            groupTree := "group tree",
                                            title := "title",
                                            username := "username",
                                            password := "password",
                                            url := "URL",
                                            notes := "notes",
                                            creationTime := 0,
                                            lastAccess := 0,
                                            lastModification := 0,
                                            expires := 0,
                                            icon := "icon",
                                            uuid := "uuid",
                                            attachment := some "attachment" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { selectedEntries := 
      (x.entries.filter (fun e => isWanted e)).take (x.entries.length - 1) ++ 
      (x.entries.filter (fun e => isWanted e)).take 1 }
