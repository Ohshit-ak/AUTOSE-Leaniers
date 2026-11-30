import ContractForge
open ContractForge

-- REQ-3: There will be a tick box to allow the user to choose to include torrent searching in the search.

-- L0 spec

structure Input where
  includeTorrent : Bool
  query          : String
  items          : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.items ∧ (i.includeTorrent ∨ it ≠ "torrent")) ∧
    (o.results.length < 100 → ∀ it ∈ i.items, (i.includeTorrent ∨ it ≠ "torrent") → it ∈ o.results) ∧
    o.results.length ≤ 100

example : Spec.pre { includeTorrent := false, query := "cats", items := ["web", "archive", "torrent"] } ∧
          Spec.post { includeTorrent := false, query := "cats", items := ["web", "archive", "torrent"] }
                    { results := ["web", "archive"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := (x.items.filter (fun it => decide (it ∈ x.items ∧ (x.includeTorrent ∨ it ≠ "torrent")))).takeWhile (fun it => x.includeTorrent ∨ it ≠ "torrent") }
