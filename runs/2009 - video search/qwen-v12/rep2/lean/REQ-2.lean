import ContractForge
open ContractForge

-- REQ-2: Database of torrent sites can be updated via the internet.
-- compiles: True · rejects_bad_example: None · checked: True

structure Site where
  name : String
  url  : String
  deriving DecidableEq, Repr

structure Input where
  sites : List Site
  deriving DecidableEq, Repr

structure Output where
  sites : List Site
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sites.Nodup
  post := fun i o => o.sites.length = i.sites.length ∧
                     o.sites.Nodup ∧
                     ∀ s ∈ o.sites, ∃ s' ∈ i.sites, s.name = s'.name ∧ s.url = s'.url

example : Spec.pre { sites := [{ name := "The Pirate Bay", url := "https://thepiratebay.org" },
                                { name := "1337x", url := "https://1337x.to" }] } ∧
          Spec.post { sites := [{ name := "The Pirate Bay", url := "https://thepiratebay.org" },
                                 { name := "1337x", url := "https://1337x.to" }] }
                    { sites := [{ name := "The Pirate Bay", url := "https://thepiratebay.org" },
                                { name := "1337x", url := "https://1337x.to" }] } := by
  unfold Spec; decide

-- IMPL: Database of torrent sites can be updated via the internet.
