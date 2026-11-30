import ContractForge
open ContractForge

-- 3.5.1/S4: By writing just one character the database will present all data which contains it or are related with it.
-- compiles: True · rejects_bad_example: True · checked: True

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
