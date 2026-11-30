import ContractForge
open ContractForge

-- REQ-6#2: Query to video link sites will retrieve the show's name, episode name and a link to the webpage itself.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := if x.query = "" then [] else
    let results := List.filter (fun v => v.name ≠ "" ∧ v.episode ≠ "" ∧ v.link ≠ "") (List.map (fun site => { name := x.query, episode := "N/A", link := site }) x.sites) |
    let results := List.take 100 results |
    let results := List.sort_by (fun v => v.name) results
    results }
