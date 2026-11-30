import ContractForge
open ContractForge

-- REQ-1: Torrent search will share the same search bar with the streaming search.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  query          : String
  includeStreams : Bool
  deriving DecidableEq, Repr

structure Output where
  torrents       : List String
  streams        : List String
  message        : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ "" ∧ i.includeStreams
  post := fun i o =>
    (o.message = "No results were found." ↔ o.torrents = [] ∧ o.streams = []) ∧
    if i.includeStreams then
      o.streams ≠ [] ∨ o.torrents ≠ []
    else
      o.torrents ≠ []

example : Spec.pre { query := "best movie", includeStreams := true } ∧ Spec.post { query := "best movie", includeStreams := true } { torrents := [], streams := ["best movie stream"], message := "" } := by
  unfold Spec; decide
