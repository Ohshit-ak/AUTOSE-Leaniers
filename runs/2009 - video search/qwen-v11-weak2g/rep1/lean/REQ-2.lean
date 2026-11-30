import ContractForge
open ContractForge

-- REQ-2: Database of torrent sites can be updated via the internet.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  sites : List String
  deriving DecidableEq, Repr

structure Output where
  updatedSites : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.updatedSites.length = i.sites.length ∧
                     (∃ site ∈ i.sites, site ∈ o.updatedSites) ∧
                     (o.updatedSites ≠ i.sites)

-- IMPL: The torrent sites database is updated via an internet connection.
example : Spec.pre { sites := ["site1", "site2"] } ∧
          Spec.post { sites := ["site1", "site2"] } { updatedSites := ["site1", "site3"] } := by
  unfold Spec; decide
