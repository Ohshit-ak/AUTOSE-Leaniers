import ContractForge
open ContractForge

-- REQ-4: Query will retrieve the no. of seed and peers, size of the file, date posted and a link to the webpage itself.

-- L0 spec

structure Torrent where
  seed  : Nat
  peer  : Nat
  size  : Nat
  date  : String
  link  : String
  deriving DecidableEq, Repr

structure Input where
  query          : String
  torrents       : List Torrent
  deriving DecidableEq, Repr

structure Output where
  torrents       : List Torrent
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => 
    (∀ it ∈ o.torrents, it ∈ i.torrents ∧ it.seed ≠ 0 ∧ it.peer ≠ 0 ∧ it.size ≠ 0 ∧
     it.date ≠ "" ∧ it.link ≠ "") ∧
    o.torrents.length ≤ 100 ∧
    (o.torrents = [] ↔ i.query = "")

example : Spec.pre { query := "example", torrents := [{ seed := 10, peer := 5, size := 500, date := "2023-10-01", link := "http://example.com" }] } ∧
          Spec.post { query := "example", torrents := [{ seed := 10, peer := 5, size := 500, date := "2023-10-01", link := "http://example.com" }] }
                    { torrents := [{ seed := 10, peer := 5, size := 500, date := "2023-10-01", link := "http://example.com" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { torrents := (x.torrents.filter (fun it => it ∈ x.torrents ∧ it.seed ≠ 0 ∧ it.peer ≠ 0 ∧ it.size ≠ 0 ∧
     it.date ≠ "" ∧ it.link ≠ "")).take 100 }
