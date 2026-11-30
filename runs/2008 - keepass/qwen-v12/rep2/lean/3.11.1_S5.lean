import ContractForge
open ContractForge

-- 3.11.1/S5: Then the user can change the group, title, user name, password, URL, notes, expiration date and attachment file.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  group     : String
  title     : String
  username  : String
  password  : String
  url       : String
  notes     : String
  expires   : String
  attachment: Option String
  deriving DecidableEq, Repr

structure Output where
  group     : String
  title     : String
  username  : String
  password  : String
  url       : String
  notes     : String
  expires   : String
  attachment: Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.group = i.group ∧
                     o.title = i.title ∧
                     o.username = i.username ∧
                     o.password = i.password ∧
                     o.url = i.url ∧
                     o.notes = i.notes ∧
                     o.expires = i.expires ∧
                     o.attachment = i.attachment

example : Spec.pre { group := "group1", title := "title1", username := "user1",
                     password := "pass1", url := "http://example.com", notes := "notes1",
                     expires := "2023-12-31", attachment := some "file.txt" } ∧
          Spec.post { group := "group1", title := "title1", username := "user1",
                      password := "pass1", url := "http://example.com", notes := "notes1",
                      expires := "2023-12-31", attachment := some "file.txt" }
                    { group := "group1", title := "title1", username := "user1",
                      password := "pass1", url := "http://example.com", notes := "notes1",
                      expires := "2023-12-31", attachment := some "file.txt" } := by
  unfold Spec; decide
