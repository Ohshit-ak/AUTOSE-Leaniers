import ContractForge
open ContractForge

-- 3.11.1/S5: Then the user can change the group, title, user name, password, URL, notes, expiration date and attachment file.
-- compiles: True · rejects_bad_example: True · checked: True

structure Group where
  name : String
  deriving DecidableEq, Repr

structure Entry where
  group     : String
  title     : String
  username  : String
  password  : String
  url       : String
  notes     : String
  expiration : String
  attachment : Option String
  deriving DecidableEq, Repr

structure Input where
  group     : String
  title     : String
  username  : String
  password  : String
  url       : String
  notes     : String
  expiration : String
  attachment : Option String
  deriving DecidableEq, Repr

structure Output where
  group     : String
  title     : String
  username  : String
  password  : String
  url       : String
  notes     : String
  expiration : String
  attachment : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.group     = i.group     ∧
                     o.title      = i.title      ∧
                     o.username   = i.username   ∧
                     o.password   = i.password   ∧
                     o.url        = i.url        ∧
                     o.notes      = i.notes      ∧
                     o.expiration = i.expiration ∧
                     o.attachment = i.attachment

example : Spec.pre { group := "Personal", title := "Bank", username := "user123", password := "pass456", url := "https://bank.com", notes := "Important", expiration := "2023-12-31", attachment := some "file.pdf" } ∧
          Spec.post { group := "Personal", title := "Bank", username := "user123", password := "pass456", url := "https://bank.com", notes := "Important", expiration := "2023-12-31", attachment := some "file.pdf" }
                    { group := "Personal", title := "Bank", username := "user123", password := "pass456", url := "https://bank.com", notes := "Important", expiration := "2023-12-31", attachment := some "file.pdf" } := by
  unfold Spec; decide
