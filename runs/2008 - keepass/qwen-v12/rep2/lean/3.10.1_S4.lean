import ContractForge
open ContractForge

-- 3.10.1/S4: He can fill in fields like: group where the entry will be added, title, user name, password, repeat password, URL, notes, expiration date and attachment file.
-- compiles: True · rejects_bad_example: None · checked: True

structure Entry where
  group      : String
  title      : String
  username   : String
  password   : String
  repeatPassword : String
  url        : String
  notes      : String
  expirationDate : String
  attachment : Option String
  deriving DecidableEq, Repr

structure Input where
  group      : String
  title      : String
  username   : String
  password   : String
  repeatPassword : String
  url        : String
  notes      : String
  expirationDate : String
  attachment : Option String
  deriving DecidableEq, Repr

structure Output where
  group      : String
  title      : String
  username   : String
  password   : String
  repeatPassword : String
  url        : String
  notes      : String
  expirationDate : String
  attachment : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.group ≠ "" ∧
                  i.title ≠ "" ∧
                  i.username ≠ "" ∧
                  i.password ≠ "" ∧
                  i.repeatPassword = i.password ∧
                  i.url ≠ "" ∧
                  i.expirationDate ≠ ""
  post := fun i o => o.group = i.group ∧
                     o.title = i.title ∧
                     o.username = i.username ∧
                     o.password = i.password ∧
                     o.repeatPassword = i.repeatPassword ∧
                     o.url = i.url ∧
                     o.notes = i.notes ∧
                     o.expirationDate = i.expirationDate ∧
                     o.attachment = i.attachment

example : Spec.pre { group := "example", title := "test", username := "user", password := "pass", repeatPassword := "pass", url := "http://example.com", notes := "notes", expirationDate := "2023-10-10", attachment := some "file.txt" } ∧
          Spec.post { group := "example", title := "test", username := "user", password := "pass", repeatPassword := "pass", url := "http://example.com", notes := "notes", expirationDate := "2023-10-10", attachment := some "file.txt" }
                    { group := "example", title := "test", username := "user", password := "pass", repeatPassword := "pass", url := "http://example.com", notes := "notes", expirationDate := "2023-10-10", attachment := some "file.txt" } := by
  unfold Spec; decide
