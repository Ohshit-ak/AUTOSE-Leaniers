import ContractForge
open ContractForge

-- REQ-1: Torrent search will share the same search bar with the streaming search.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  query          : String
  deriving DecidableEq, Repr

structure Output where
  torrents       : List String
  streams        : List String
  message        : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o =>
    (o.message = "No results were found." ↔ o.torrents = [] ∧ o.streams = []) ∧
    (o.torrents.length + o.streams.length > 0 →
      ∃ t ∈ o.torrents, ∃ s ∈ o.streams, i.query = t ∨ i.query = s)

example : Spec.pre { query := "game" } ∧ Spec.post { query := "game" } { torrents := [], streams := [], message := "No results were found." } := by
  unfold Spec; decide
