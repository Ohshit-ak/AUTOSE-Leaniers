import ContractForge
open ContractForge

-- REQ-5#2: Query to video hosting sites will retrieve full video name, length, date posted and a link to the video itself.
-- compiles: True · rejects_bad_example: True · checked: True

structure Video where
  name     : String
  length   : Nat
  date     : String
  link     : String
  deriving DecidableEq, Repr

structure Input where
  query          : String
  sites          : List String
  fullVideoInfo : Bool
  deriving DecidableEq, Repr

structure Output where
  results : List Video
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ "" ∧ i.fullVideoInfo
  post := fun i o =>
    (∀ v ∈ o.results, v.name ≠ "" ∧ 0 < v.length ∧ v.date ≠ "" ∧ v.link ≠ "" ∧
     v.name = i.query) ∧
    o.results.length ≤ 100

example : Spec.pre { query := "cats", sites := ["example.com"], fullVideoInfo := true } ∧ Spec.post { query := "cats", sites := ["example.com"], fullVideoInfo := true } { results := [] } := by
  unfold Spec; decide
