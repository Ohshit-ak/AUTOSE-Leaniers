import ContractForge
open ContractForge

-- 3.9.1/S3: After that a menu of options to choose from appears and the user can select to search for: title, user name, password, URL, notes, group name.
-- compiles: True · rejects_bad_example: True · checked: True

structure Group where
  title   : String
  username: String
  password: String
  url     : String
  notes   : String
  group_name: String
  deriving DecidableEq, Repr

structure Input where
  groups : List Group
  selection : String
  deriving DecidableEq, Repr

structure Output where
  results : List Group
  deriving DecidableEq, Repr

-- an item may be returned: it matches the selection
def Wanted (g : Group) (sel : String) : Bool :=
  sel == "title"   → g.title   ≠ ""
  ∨ sel == "username"→ g.username≠ ""
  ∨ sel == "password"→ g.password≠ ""
  ∨ sel == "url"     → g.url     ≠ ""
  ∨ sel == "notes"   → g.notes   ≠ ""
  ∨ sel == "group_name"→ g.group_name ≠ ""

def Spec : Contract Input Output where
  pre  := fun i => i.selection ∈ ["title", "username", "password", "url", "notes", "group_name"]
  post := fun i o =>
    (∀ g ∈ o.results, g ∈ i.groups ∧ Wanted g i.selection = true) ∧
    (o.results.length < 100 → ∀ g ∈ i.groups, Wanted g i.selection = true → g ∈ o.results) ∧
    o.results.length ≤ 100

example : Spec.pre { groups := [{ title := "Group1", username := "user1", password := "pass1", url := "url1", notes := "notes1", group_name := "Group1" }],
                     selection := "title" } ∧
          Spec.post { groups := [{ title := "Group1", username := "user1", password := "pass1", url := "url1", notes := "notes1", group_name := "Group1" }],
                      selection := "title" }
                    { results := [{ title := "Group1", username := "user1", password := "pass1", url := "url1", notes := "notes1", group_name := "Group1" }] } := by
  unfold Spec; decide
