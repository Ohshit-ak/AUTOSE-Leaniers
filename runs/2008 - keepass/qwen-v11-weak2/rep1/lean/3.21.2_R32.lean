import ContractForge
open ContractForge

-- 3.21.2/R32: Title, username or URL cannot be changed in a TAN entry.
-- compiles: True · rejects_bad_example: True · checked: True

structure TANEntry where
  title   : String
  username: String
  url     : String
  deriving DecidableEq, Repr

structure Input where
  tanEntry : TANEntry
  newTitle : String
  newUsername : String
  newUrl : String
  deriving DecidableEq, Repr

structure Output where
  tanEntry : TANEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.tanEntry = i.tanEntry

example : Spec.pre { tanEntry := { title := "Old Title", username := "OldUser", url := "http://oldurl.com" },
                     newTitle := "New Title", newUsername := "NewUser", newUrl := "http://newurl.com" } ∧
          Spec.post { tanEntry := { title := "Old Title", username := "OldUser", url := "http://oldurl.com" },
                      newTitle := "New Title", newUsername := "NewUser", newUrl := "http://newurl.com" }
                    { tanEntry := { title := "Old Title", username := "OldUser", url := "http://oldurl.com" } } := by
  unfold Spec; decide
