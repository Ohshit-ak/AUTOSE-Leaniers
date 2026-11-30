import ContractForge
open ContractForge

-- 3.10.1/S4: He can fill in fields like: group where the entry will be added, title, user name, password, repeat password, URL, notes, expiration date and attachment file.

-- L0 spec

structure Input where
  group     : String
  title     : String
  username  : String
  password  : String
  repeatPassword : String
  url      : String
  notes    : String
  expirationDate : String
  attachmentFile : Option String
  deriving DecidableEq, Repr

structure Output where
  accepted  : Bool
  message   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.group ≠ "" ∧
                 i.title ≠ "" ∧
                 i.username ≠ "" ∧
                 i.password ≠ "" ∧
                 i.repeatPassword ≠ "" ∧
                 i.url ≠ "" ∧
                 i.expirationDate ≠ "" ∧
                 i.attachmentFile.isSome →
                 i.password = i.repeatPassword
  post := fun i o => (o.accepted = true ↔ i.attachmentFile.isSome) ∧
                     (o.accepted = true ↔
                      i.group.isEmpty → o.message = "Group cannot be empty.") ∧
                     (o.accepted = true ↔
                      i.title.isEmpty → o.message = "Title cannot be empty.") ∧
                     (o.accepted = true ↔
                      i.username.isEmpty → o.message = "Username cannot be empty.") ∧
                     (o.accepted = true ↔
                      i.password.isEmpty → o.message = "Password cannot be empty.") ∧
                     (o.accepted = true ↔
                      i.repeatPassword.isEmpty → o.message = "Repeat Password cannot be empty.") ∧
                     (o.accepted = true ↔
                      i.url.isEmpty → o.message = "URL cannot be empty.") ∧
                     (o.accepted = true ↔
                      i.expirationDate.isEmpty → o.message = "Expiration Date cannot be empty.") ∧
                     (o.accepted = true ↔
                      i.attachmentFile = none → o.message = "Attachment File cannot be empty.") ∧
                     (o.accepted = false → o.message = "")

example : Spec.pre { group := "Tech", title := "Example Entry", username := "user123",
                     password := "pass456", repeatPassword := "pass456",
                     url := "http://example.com", notes := "notes",
                     expirationDate := "2023-10-01", attachmentFile := some "file.txt" } ∧
          Spec.post { group := "Tech", title := "Example Entry", username := "user123",
                      password := "pass456", repeatPassword := "pass456",
                      url := "http://example.com", notes := "notes",
                      expirationDate := "2023-10-01", attachmentFile := some "file.txt" }
                    { accepted := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (x.group.isEmpty ∨ x.title.isEmpty ∨ x.username.isEmpty ∨ x.password.isEmpty ∨ x.repeatPassword.isEmpty ∨ x.url.isEmpty ∨ x.expirationDate.isEmpty ∨ x.attachmentFile = none),
    message := if x.group.isEmpty then "Group cannot be empty." else
               if x.title.isEmpty then "Title cannot be empty." else
               if x.username.isEmpty then "Username cannot be empty." else
               if x.password.isEmpty then "Password cannot be empty." else
               if x.repeatPassword.isEmpty then "Repeat Password cannot be empty." else
               if x.url.isEmpty then "URL cannot be empty." else
               if x.expirationDate.isEmpty then "Expiration Date cannot be empty." else
               if x.attachmentFile = none then "Attachment File cannot be empty." else
               "" }
