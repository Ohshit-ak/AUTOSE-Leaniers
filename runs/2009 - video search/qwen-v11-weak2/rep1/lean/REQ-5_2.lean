import ContractForge
open ContractForge

-- REQ-5#2: Query to video hosting sites will retrieve full video name, length, date posted and a link to the video itself.
-- compiles: True · rejects_bad_example: True · checked: True

structure Video where
  name      : String
  length    : Nat
  datePosted: String
  link      : String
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
    (∀ it ∈ o.results, it.name ≠ "" ∧ 0 < it.length ∧ it.datePosted ≠ "" ∧ it.link ≠ "") ∧
    (∀ it ∈ o.results, it.name = i.query) ∧
    o.results.length ≤ 100 ∧
    (∀ it ∈ o.results, ∃ site ∈ i.sites, it.link.contains site)

example : Spec.pre { query := "cats", sites := ["site1", "site2"] } ∧ Spec.post { query := "cats", sites := ["site1", "site2"] } { results := [] } := by
  unfold Spec; decide
