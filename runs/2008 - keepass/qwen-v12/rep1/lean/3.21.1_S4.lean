import ContractForge
open ContractForge

-- 3.21.1/S4: In TAN entries, user cannot change the title, user name or URL but notes can be added.
-- compiles: True · rejects_bad_example: True · checked: True

structure TANEntry where
  title    : String
  userName : String
  url      : String
  notes    : List String
  deriving DecidableEq, Repr

structure Input where
  entry : TANEntry
  deriving DecidableEq, Repr

structure Output where
  entry : TANEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.entry.title    = i.entry.title    ∧
                     o.entry.userName = i.entry.userName ∧
                     o.entry.url      = i.entry.url      ∧
                     o.entry.notes    = i.entry.notes    ∨
                     o.entry.notes    ≠ i.entry.notes    ∧ o.entry.notes.length > 0

example : Spec.pre { entry := { title := "Example", userName := "user", url := "http://example.com", notes := ["note1", "note2"] } } ∧
          Spec.post { entry := { title := "Example", userName := "user", url := "http://example.com", notes := ["note1", "note2"] } }
                     { entry := { title := "Example", userName := "user", url := "http://example.com", notes := ["note1", "note2", "note3"] } } := by
  unfold Spec; decide
