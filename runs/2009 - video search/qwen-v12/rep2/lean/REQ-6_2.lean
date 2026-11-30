import ContractForge
open ContractForge

-- REQ-6#2: Query to video link sites will retrieve the show's name, episode name and a link to the webpage itself.
-- compiles: True · rejects_bad_example: True · checked: True

structure Video where
  name   : String
  episode: String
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
    (∀ v ∈ o.results, v.name ≠ "" ∧ v.episode ≠ "" ∧ v.link ≠ "") ∧
    (∀ v ∈ o.results, v.name = i.query) ∧
    (o.results.length ≤ 100) ∧
    List.Pairwise (fun a b => a.name ≤ b.name) o.results ∧
    (o.results = [] ↔ i.query = "")

example : Spec.pre { query := "Breaking Bad", sites := ["site1", "site2"] } ∧
          Spec.post { query := "Breaking Bad", sites := ["site1", "site2"] }
                    { results := [{ name := "Breaking Bad", episode := "Pilot", link := "site1/link1" },
                                  { name := "Breaking Bad", episode := "Pilot", link := "site2/link2" }] } := by
  unfold Spec; decide
