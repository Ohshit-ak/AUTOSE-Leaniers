import ContractForge
open ContractForge

-- REQ-2: Database of torrent sites can be updated via the internet.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  torrents : List String
  deriving DecidableEq, Repr

structure Output where
  torrents : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  -- IMPL: Database updates are fetched via HTTP requests to a dedicated server.
  pre  := fun i => i.torrents.length > 0
  post := fun i o => o.torrents.length = i.torrents.length + 1

example : Spec.pre { torrents := ["site1", "site2"] } ∧
          Spec.post { torrents := ["site1", "site2"] } { torrents := ["site1", "site2", "newSite"] } := by
  unfold Spec; decide
