import ContractForge
open ContractForge

-- REQ-2: Database of torrent sites can be updated via the internet.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { torrents := x.torrents ++ ["newSite"] }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
