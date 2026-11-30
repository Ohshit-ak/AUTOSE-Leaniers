import ContractForge
open ContractForge

-- REQ-6#2: Query to video link sites will retrieve the show's name, episode name and a link to the webpage itself.
-- compiles: True · rejects_bad_example: True · checked: True

structure Show where
  name     : String
  episode  : String
  link     : String
  deriving DecidableEq, Repr

structure Input where
  query      : String
  sites      : List String
  deriving DecidableEq, Repr

structure Output where
  results   : List Show
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => 
    ∀ it ∈ o.results, 
      it.name    = i.query ∧
      it.episode ≠ "" ∧
      it.link    ≠ "" ∧
      it.name    ∈ i.sites

example : Spec.pre { query := "Friends", sites := ["site1", "site2"] } ∧ Spec.post { query := "Friends", sites := ["site1", "site2"] } { results := [] } := by
  unfold Spec; decide
