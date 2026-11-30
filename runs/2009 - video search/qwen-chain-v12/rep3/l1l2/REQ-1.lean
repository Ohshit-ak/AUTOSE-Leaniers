import ContractForge
open ContractForge

-- REQ-1: Torrent search will share the same search bar with the streaming search.

-- L0 spec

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

-- L1 architecture (mode=chain, success=False)

structure Mid where
  torrents       : List String
  streams        : List String
  query          : String
  deriving DecidableEq, Repr

def FindResultsContract : Contract Input Mid where
  pre  := fun _ => True
  post := fun i m => ((m.torrents.length + m.streams.length > 0 →
      ∃ t ∈ m.torrents, ∃ s ∈ m.streams, i.query = t ∨ i.query = s) ∧
    (m.torrents = [] ∧ m.streams = [] ↔ i.query = "")) ∧ m.query = i.query

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.message = "No results were found." ↔ m.torrents = [] ∧ m.streams = []) ∧
    (m.torrents.length + m.streams.length > 0 →
      ∃ t ∈ m.torrents, ∃ s ∈ m.streams, m.query = t ∨ m.query = s)
