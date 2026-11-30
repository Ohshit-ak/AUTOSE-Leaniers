import ContractForge
open ContractForge

-- REQ-2: Database of torrent sites can be updated via the internet.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sites := x.sites.filter (fun s => decide (∃ s' ∈ x.sites, s.name = s'.name ∧ s.url = s'.url)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
