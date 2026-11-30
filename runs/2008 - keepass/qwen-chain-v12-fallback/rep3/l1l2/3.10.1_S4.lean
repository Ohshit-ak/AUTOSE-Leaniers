import ContractForge
open ContractForge

-- 3.10.1/S4: He can fill in fields like: group where the entry will be added, title, user name, password, repeat password, URL, notes, expiration date and attachment file.

-- L0 spec

structure Input where
  group      : String
  title      : String
  username   : String
  password   : String
  repeatPassword : String
  url       : String
  notes     : String
  expirationDate : String
  attachmentFile : Option String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  group   : String
  title   : String
  username : String
  url     : String
  notes   : String
  expirationDate : String
  attachmentFile : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 
    i.group ≠ "" ∧
    i.title ≠ "" ∧
    i.username ≠ "" ∧
    i.password ≠ "" ∧
    i.repeatPassword ≠ "" ∧
    i.url ≠ "" ∧
    i.expirationDate ≠ ""
  post := fun i o =>
    o.success = true ↔
    i.password = i.repeatPassword ∧
    o.message = "Entry added successfully." ∧
    o.group = i.group ∧
    o.title = i.title ∧
    o.username = i.username ∧
    o.url = i.url ∧
    o.notes = i.notes ∧
    o.expirationDate = i.expirationDate ∧
    o.attachmentFile = i.attachmentFile

example : Spec.pre { group := "General", title := "Test Entry", username := "user123", 
                     password := "pass123", repeatPassword := "pass123", 
                     url := "http://example.com", notes := "Some notes", 
                     expirationDate := "2023-12-31", attachmentFile := some "file.txt" } ∧
          Spec.post { group := "General", title := "Test Entry", username := "user123", 
                      password := "pass123", repeatPassword := "pass123", 
                      url := "http://example.com", notes := "Some notes", 
                      expirationDate := "2023-12-31", attachmentFile := some "file.txt" }
                    { success := true, message := "Entry added successfully.", 
                      group := "General", title := "Test Entry", username := "user123", 
                      url := "http://example.com", notes := "Some notes", 
                      expirationDate := "2023-12-31", attachmentFile := some "file.txt" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { success := x.password = x.repeatPassword,
    message := if x.password = x.repeatPassword then "Entry added successfully." else "Passwords do not match.",
    group := x.group,
    title := x.title,
    username := x.username,
    url := x.url,
    notes := x.notes,
    expirationDate := x.expirationDate,
    attachmentFile := x.attachmentFile }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
