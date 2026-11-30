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
  length  : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ r ∈ o.results, i.items.contains r ∨ i.query.toList.any (fun c => r.contains c)) ∧
    o.results.length > 0 ∧
    o.results.length ≤ 100

example : Spec.pre { query := "a", items := ["apple", "banana", "apricot", "cherry"] } ∧
          Spec.post { query := "a", items := ["apple", "banana", "apricot", "cherry"] }
                    { results := ["apple", "apricot", "banana"], length := 3 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := (x.items.filter (fun r => x.items.contains r ∨ x.query.toList.any (fun c => r.contains c))).take 100,
    length := ((x.items.filter (fun r => x.items.contains r ∨ x.query.toList.any (fun c => r.contains c))).take 100).length }
