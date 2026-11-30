import ContractForge
open ContractForge

-- REQ-2#2: Database of video hosting and video linking sites can be updated via the internet.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  sites : List String
  deriving DecidableEq, Repr

structure Output where
  updated : Bool
  deriving DecidableEq, Repr

-- IMPL: Database update via the internet

def Spec : Contract Input Output where
  pre  := fun i => i.sites.length > 0
  post := fun i o => o.updated = true

example : Spec.pre { sites := ["site1.com", "site2.com"] } ∧
          Spec.post { sites := ["site1.com", "site2.com"] } { updated := true } := by
  unfold Spec; decide
