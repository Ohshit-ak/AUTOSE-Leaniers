import ContractForge
open ContractForge

-- 2.2.6.1/S1: Specimens/samples collected for laboratory testing must be assigned an identifier (i.e., Specimen ID) that is unique within the jurisdiction.
-- compiles: True · rejects_bad_example: True · checked: True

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
                      ∃ s' ∈ i.specimens, s'.id = s.id) ∧
                     o.specimens ≠ [] ∧
                     o.jurisdiction = i.jurisdiction

example : Spec.pre { specimens := [{ id := "1234", jurisdiction := "NY" },
                                    { id := "5678", jurisdiction := "NY" }],
                     jurisdiction := "NY" } ∧
          Spec.post { specimens := [{ id := "1234", jurisdiction := "NY" },
                                    { id := "5678", jurisdiction := "NY" }],
                      jurisdiction := "NY" }
                    { specimens := [{ id := "1234", jurisdiction := "NY" },
                                    { id := "5678", jurisdiction := "NY" }],
                      jurisdiction := "NY" } := by
  unfold Spec; decide
