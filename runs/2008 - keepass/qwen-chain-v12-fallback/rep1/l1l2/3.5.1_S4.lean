import ContractForge
open ContractForge

-- 3.5.1/S4: By writing just one character the database will present all data which contains it or are related with it.

-- L0 spec

structure Input where
  query : String
  items : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query.length ≤ 1
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.items ∧ it.toList.any (· == i.query.toList.head?.getD ' ')) ∧
    (o.results.length ≤ 100) ∧
    (o.results = [] ↔ i.query.isEmpty)

example : Spec.pre { query := "a", items := ["apple", "banana", "apricot", "cherry"] } ∧
          Spec.post { query := "a", items := ["apple", "banana", "apricot", "cherry"] }
                    { results := ["apple", "apricot"] } := by
  unfold Spec; decide

example : Spec.pre { query := "", items := ["apple", "banana", "apricot", "cherry"] } ∧
          Spec.post { query := "", items := ["apple", "banana", "apricot", "cherry"] }
                    { results := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := if x.query.isEmpty then [] else
      (x.items.filter (fun it => it ∈ x.items ∧ it.toList.any (· == x.query.toList.head?.getD ' '))).take 100 }
