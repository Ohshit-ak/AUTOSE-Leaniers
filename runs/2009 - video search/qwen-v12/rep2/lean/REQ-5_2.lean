import ContractForge
open ContractForge

-- REQ-5#2: Query to video hosting sites will retrieve full video name, length, date posted and a link to the video itself.
-- compiles: False · rejects_bad_example: None · checked: False

structure Video where
  name   : String
  length : Nat
  date   : String
  link   : String
  deriving DecidableEq, Repr

structure Input where
  query          : String
  sites          : List String
  deriving DecidableEq, Repr

structure Output where
  results : List Video
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it.name ≠ "" ∧ it.length ≠ 0 ∧ it.date ≠ "" ∧ it.link ≠ "") ∧
    (∀ it ∈ o.results, it.name = i.query) ∧
    (o.results.length ≤ 100 → ∀ it ∈ i.sites, it ∈ o.results)

example : Spec.pre { query := "cats", sites := ["site1", "site2"] } ∧
          Spec.post { query := "cats", sites := ["site1", "site2"] }
                    { results := [{ name := "cats", length := 120, date := "2023-01-01", link := "http://site1.com/cats" },
                                  { name := "cats", length := 150, date := "2023-01-02", link := "http://site2.com/cats" }] } := by
  unfold Spec; decide
