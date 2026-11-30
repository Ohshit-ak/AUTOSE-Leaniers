import ContractForge
open ContractForge

-- 3.10.1/S4: He can fill in fields like: group where the entry will be added, title, user name, password, repeat password, URL, notes, expiration date and attachment file.

-- L0 spec

structure Input where
  group       : String
  title       : String
  username    : String
  password    : String
  repeatPassword : String
  url         : String
  notes       : String
  expirationDate : String
  attachmentFile : Option String
  deriving DecidableEq, Repr

structure Output where
  group       : String
  title       : String
  username    : String
  password    : String
  url         : String
  notes       : String
  expirationDate : String
  attachmentFile : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.group ≠ "" ∧ i.title ≠ "" ∧ i.username ≠ "" ∧ i.password ≠ "" ∧
                 i.repeatPassword = i.password ∧ i.url ≠ "" ∧ i.notes ≠ ""
  post := fun i o => o.group = i.group ∧ o.title = i.title ∧ o.username = i.username ∧
                  o.password = i.password ∧ o.url = i.url ∧ o.notes = i.notes ∧
                  o.expirationDate = i.expirationDate ∧
                  o.attachmentFile = i.attachmentFile

example : Spec.pre { group := "General", title := "Test Entry", username := "user123",
                     password := "pass456", repeatPassword := "pass456", url := "http://example.com",
                     notes := "Some notes", expirationDate := "2023-12-31", attachmentFile := some "file.txt" } ∧
          Spec.post { group := "General", title := "Test Entry", username := "user123",
                      password := "pass456", repeatPassword := "pass456", url := "http://example.com",
                      notes := "Some notes", expirationDate := "2023-12-31", attachmentFile := some "file.txt" }
                    { group := "General", title := "Test Entry", username := "user123",
                      password := "pass456", url := "http://example.com", notes := "Some notes",
                      expirationDate := "2023-12-31", attachmentFile := some "file.txt" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { group := x.group,
    title := x.title,
    username := x.username,
    password := x.password,
    url := x.url,
    notes := x.notes,
    expirationDate := x.expirationDate,
    attachmentFile := x.attachmentFile }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
