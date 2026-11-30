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

-- L1 architecture (mode=chain, success=False)

structure Mid where
  message : String
  deriving DecidableEq, Repr

def ValidateInputContract : Contract Input Mid where
  pre  := fun i => i.group ≠ "" ∧
                   i.title ≠ "" ∧
                   i.username ≠ "" ∧
                   i.password ≠ "" ∧
                   i.repeatPassword ≠ "" ∧
                   i.url ≠ "" ∧
                   i.expirationDate ≠ "" ∧
                   i.attachmentFile.isSome →
                   i.password = i.repeatPassword
  post := fun i m => (m.message = "Group cannot be empty." ↔ i.group.isEmpty) ∧
                     (m.message = "Title cannot be empty." ↔ i.title.isEmpty) ∧
                     (m.message = "Username cannot be empty." ↔ i.username.isEmpty) ∧
                     (m.message = "Password cannot be empty." ↔ i.password.isEmpty) ∧
                     (m.message = "Repeat Password cannot be empty." ↔ i.repeatPassword.isEmpty) ∧
                     (m.message = "URL cannot be empty." ↔ i.url.isEmpty) ∧
                     (m.message = "Expiration Date cannot be empty." ↔ i.expirationDate.isEmpty) ∧
                     (m.message = "Attachment File cannot be empty." ↔ i.attachmentFile = none) ∧
                     (m.message = "" ↔ i.group ≠ "" ∧ i.title ≠ "" ∧ i.username ≠ "" ∧ i.password ≠ "" ∧ i.repeatPassword ≠ "" ∧ i.url ≠ "" ∧ i.expirationDate ≠ "" ∧ i.attachmentFile.isSome)

def GenerateOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.accepted = true ↔ m.message = "") ∧
                     (o.message = "Group cannot be empty." ↔ m.message = "Group cannot be empty.") ∧
                     (o.message = "Title cannot be empty." ↔ m.message = "Title cannot be empty.") ∧
                     (o.message = "Username cannot be empty." ↔ m.message = "Username cannot be empty.") ∧
                     (o.message = "Password cannot be empty." ↔ m.message = "Password cannot be empty.") ∧
                     (o.message = "Repeat Password cannot be empty." ↔ m.message = "Repeat Password cannot be empty.") ∧
                     (o.message = "URL cannot be empty." ↔ m.message = "URL cannot be empty.") ∧
                     (o.message = "Expiration Date cannot be empty." ↔ m.message = "Expiration Date cannot be empty.") ∧
                     (o.message = "Attachment File cannot be empty." ↔ m.message = "Attachment File cannot be empty.")
