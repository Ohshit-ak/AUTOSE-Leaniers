import ContractForge
open ContractForge

-- 3.15.1/I3: The third method is to use the system-wide auto-type hot key so that KeePass can search all entries in the database for matching sequences.

-- L0 spec

structure Input where
  query          : String
  entries        : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

-- an entry may be returned: it contains the query sequence
def Match (query : String) (entry : String) : Bool :=
  entry.contains query

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.entries ∧ Match i.query it = true) ∧
    (o.results.length < 100 → ∀ it ∈ i.entries, Match i.query it = true → it ∈ o.results) ∧
    o.results.length ≤ 100 ∧
    List.Pairwise (fun a b => a.length ≤ b.length) o.results

example : Spec.pre { query := "cat", entries := [] } ∧ Spec.post { query := "cat", entries := [] } { results := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := (x.entries.filter (fun it => it ∈ x.entries ∧ Match x.query it = true)).take 100 }
