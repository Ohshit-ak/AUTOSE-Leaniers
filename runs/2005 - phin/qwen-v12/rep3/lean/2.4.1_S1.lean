import ContractForge
open ContractForge

-- 2.4.1/S1: Systems supporting OM should allow for analytical searches based upon multiple criteria.
-- compiles: False · rejects_bad_example: None · checked: False

structure DataItem where
  name   : String
  status : String
  location : String
  date   : String
  deriving DecidableEq, Repr

structure Input where
  criteria : List String
  items    : List DataItem
  deriving DecidableEq, Repr

structure Output where
  results : List DataItem
  deriving DecidableEq, Repr

-- A data item matches the criteria if its name, status, location, and date
-- satisfy the corresponding criteria (empty criteria means no filter)
def MatchesCriteria (i : Input) (it : DataItem) : Bool :=
  i.criteria.length = 4 ∧
  (i.criteria[0] = "" ∨ it.name = i.criteria[0]) ∧
  (i.criteria[1] = "" ∨ it.status = i.criteria[1]) ∧
  (i.criteria[2] = "" ∨ it.location = i.criteria[2]) ∧
  (i.criteria[3] = "" ∨ it.date = i.criteria[3])

def Spec : Contract Input Output where
  pre  := fun i => i.items.Nodup
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.items ∧ MatchesCriteria i it = true) ∧
    (o.results.length < 100 → ∀ it ∈ i.items, MatchesCriteria i it = true → it ∈ o.results) ∧
    o.results.length ≤ 100

example : Spec.pre { criteria := ["", "", "", ""], items := [{ name := "A1", status := "active", location := "location1", date := "2023-01-01" },
                                                             { name := "A2", status := "inactive", location := "location2", date := "2023-02-01" }] } ∧
          Spec.post { criteria := ["", "", "", ""], items := [{ name := "A1", status := "active", location := "location1", date := "2023-01-01" },
                                                              { name := "A2", status := "inactive", location := "location2", date := "2023-02-01" }] }
                    { results := [{ name := "A1", status := "active", location := "location1", date := "2023-01-01" },
                                  { name := "A2", status := "inactive", location := "location2", date := "2023-02-01" }] } := by
  unfold Spec; decide
