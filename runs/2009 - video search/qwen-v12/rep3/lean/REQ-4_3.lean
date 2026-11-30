import ContractForge
open ContractForge

-- REQ-4#3: Any torrent result with 0 seeds will not be displayed.
-- compiles: True · rejects_bad_example: True · checked: True

structure Torrent where
  name    : String
  seeds   : Nat
  size    : Nat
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
    (∀ it ∈ o.results, it ∈ i.torrents ∧ it.seeds ≠ 0) ∧
    (o.results = [] ↔ i.torrents.all (fun t => t.seeds = 0))

example : Spec.pre { torrents := [{ name := "torrent1", seeds := 5, size := 100 },
                                   { name := "torrent2", seeds := 0, size := 200 }] } ∧
          Spec.post { torrents := [{ name := "torrent1", seeds := 5, size := 100 },
                                    { name := "torrent2", seeds := 0, size := 200 }] }
                    { results := [{ name := "torrent1", seeds := 5, size := 100 }] } := by
  unfold Spec; decide
