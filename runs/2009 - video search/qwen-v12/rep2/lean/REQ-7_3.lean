import ContractForge
open ContractForge

-- REQ-7#3: Any torrent result with a rating of less than 1 will not be displayed.
-- compiles: True · rejects_bad_example: True · checked: True

structure Torrent where
  name   : String
  rating : Nat
  deriving DecidableEq, Repr

structure Input where
  torrents : List Torrent
  deriving DecidableEq, Repr

structure Output where
  results : List Torrent
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => 
    (∀ it ∈ o.results, it.rating ≥ 1) ∧
    (o.results = [] ↔ i.torrents.all (fun t => t.rating ≥ 1))

example : Spec.pre { torrents := [{ name := "torrent1", rating := 0 }, { name := "torrent2", rating := 1 }, { name := "torrent3", rating := 2 }] } ∧ Spec.post { torrents := [{ name := "torrent1", rating := 0 }, { name := "torrent2", rating := 1 }, { name := "torrent3", rating := 2 }] } { results := [{ name := "torrent2", rating := 1 }, { name := "torrent3", rating := 2 }] } := by
  unfold Spec; decide
