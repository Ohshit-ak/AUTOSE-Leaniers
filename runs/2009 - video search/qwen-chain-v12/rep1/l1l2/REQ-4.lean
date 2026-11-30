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
  query : String
  torrents : List Torrent
  deriving DecidableEq, Repr

structure Output where
  seed  : Nat
  peer  : Nat
  size  : Nat
  date  : String
  link  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => 
    (∀ t ∈ i.torrents, t.seed = o.seed ∧ t.peer = o.peer ∧ t.size = o.size ∧
     t.date = o.date ∧ t.link = o.link)

example : Spec.pre { query := "example torrent", torrents := [{ seed := 10, peer := 5, size := 100, date := "2023-10-01", link := "http://example.com/torrent1" }] } ∧
          Spec.post { query := "example torrent", torrents := [{ seed := 10, peer := 5, size := 100, date := "2023-10-01", link := "http://example.com/torrent1" }] }
                    { seed := 10, peer := 5, size := 100, date := "2023-10-01", link := "http://example.com/torrent1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { seed := x.torrents.head.seed,
    peer := x.torrents.head.peer,
    size := x.torrents.head.size,
    date := x.torrents.head.date,
    link := x.torrents.head.link }
