import ContractForge
open ContractForge

-- REQ-5#2: Query to video hosting sites will retrieve full video name, length, date posted and a link to the video itself.

-- L0 spec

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
    (∀ it ∈ o.results, it.name ≠ "" ∧ 0 < it.length ∧ it.date ≠ "" ∧ it.link ≠ "") ∧
    (∀ it ∈ o.results, it.name = i.query) ∧
    (o.results.length ≤ 100 → ∀ it ∈ i.sites, it ∈ o.results.map (fun v => v.name)) ∧
    (o.results ≠ [])

example : Spec.pre { query := "cats", sites := [] } ∧ Spec.post { query := "cats", sites := [] }
          { results := [{ name := "cats", length := 120, date := "2023-10-01", link := "http://site1.com/cats" },
                        { name := "cats", length := 150, date := "2023-10-02", link := "http://site2.com/cats" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := 
      x.sites.filter fun v => 
        List.any fun it => it.name = x.query (x.sites.filter fun v => v = it.name).map (fun v => Video.{name := x.query, length := 120, date := "2023-10-01", link := "http://site1.com/cats"})
  }
