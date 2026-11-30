import ContractForge
open ContractForge

-- REQ-7#3: Any torrent result with a rating of less than 1 will not be displayed.

-- L0 spec

structure Item where
  name   : String
  rating : Nat
  deriving DecidableEq, Repr

structure Input where
  query          : String
  items          : List Item
  deriving DecidableEq, Repr

structure Output where
  results : List Item
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => 
    (∀ it ∈ o.results, it.rating ≥ 1 ∧ it ∈ i.items) ∧
    (o.results = [] ↔ i.items.all (fun it => it.rating ≥ 1))

example : Spec.pre { query := "cats", items := [{ name := "cats", rating := 3 },
                                                { name := "dogs", rating := 0 }] } ∧
          Spec.post { query := "cats", items := [{ name := "cats", rating := 3 },
                                                  { name := "dogs", rating := 0 }] }
                    { results := [{ name := "cats", rating := 3 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := x.items.filter (fun it => it.rating ≥ 1) }
