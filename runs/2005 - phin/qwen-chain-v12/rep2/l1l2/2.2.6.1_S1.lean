import ContractForge
open ContractForge

-- 2.2.6.1/S1: Specimens/samples collected for laboratory testing must be assigned an identifier (i.e., Specimen ID) that is unique within the jurisdiction.

-- L0 spec

structure Specimen where
  id         : String
  jurisdiction : String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  jurisdiction : String
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  jurisdiction : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.jurisdiction ≠ ""
  post := fun i o => o.specimens.Nodup ∧
                     (∀ s ∈ o.specimens, s.jurisdiction = i.jurisdiction ∧
                      ∃ s' ∈ i.specimens, s' = s) ∧
                     o.jurisdiction = i.jurisdiction ∧
                     o.specimens.length = i.specimens.length

example : Spec.pre { specimens := [{ id := "123", jurisdiction := "NY" },
                                    { id := "456", jurisdiction := "NY" }],
                     jurisdiction := "NY" } ∧
          Spec.post { specimens := [{ id := "123", jurisdiction := "NY" },
                                    { id := "456", jurisdiction := "NY" }],
                      jurisdiction := "NY" }
                    { specimens := [{ id := "123", jurisdiction := "NY" },
                                    { id := "456", jurisdiction := "NY" }],
                      jurisdiction := "NY" } := by
  unfold Spec; decide

def Trivial (x : Input) : Output :=
  { specimens := x.specimens, jurisdiction := x.jurisdiction }

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { specimens := (x.specimens.filter (fun s => s.jurisdiction = x.jurisdiction)).map fun s =>
    { id := s.id, jurisdiction := s.jurisdiction },
    jurisdiction := x.jurisdiction }
