import ContractForge
open ContractForge

-- REQ-4: Query will retrieve the no. of seed and peers, size of the file, date posted and a link to the webpage itself.

-- L0 spec

structure Torrent where
  seed  : Nat
  peers : Nat
  size  : Nat
  date  : String
  link  : String
  deriving DecidableEq, Repr

structure Input where
  query : String
  torrents : List Torrent
  deriving DecidableEq, Repr

structure Output where
  results : List Torrent
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.torrents ∧
      it.seed = it.seed ∧
      it.peers = it.peers ∧
      it.size = it.size ∧
      it.date = it.date ∧
      it.link = it.link)
    ∧ o.results.length ≤ 100
    ∧ o.results.length > 0

example : Spec.pre { query := "example-torrent", torrents := [{ seed := 5, peers := 10, size := 100, date := "2023-01-01", link := "http://example.com" }] } ∧
          Spec.post { query := "example-torrent", torrents := [{ seed := 5, peers := 10, size := 100, date := "2023-01-01", link := "http://example.com" }] }
                    { results := [{ seed := 5, peers := 10, size := 100, date := "2023-01-01", link := "http://example.com" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := (x.torrents.filter (fun it => it ∈ x.torrents ∧
      it.seed = it.seed ∧
      it.peers = it.peers ∧
      it.size = it.size ∧
      it.date = it.date ∧
      it.link = it.link)).take 100 }
