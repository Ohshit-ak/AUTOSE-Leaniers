import ContractForge
open ContractForge

-- 3.2.3.1/S1: A selection of such documents will be included in any VCD; they will be produced by national units according to national legislation.
-- compiles: True · rejects_bad_example: None · checked: False

structure Document where
  title   : String
  content : String
  deriving DecidableEq, Repr

structure Input where
  documents : List Document
  nationalLegislation : String
  deriving DecidableEq, Repr

structure Output where
  vcd : List Document
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.documents.Nodup
  post := fun i o => o.vcd.Nodup ∧
                     (∀ d ∈ o.vcd, i.documents.contains d) ∧
                     (∀ d ∈ o.vcd, i.nationalLegislation ≠ "" →
                       (d.title.contains "national" ∨ d.content.contains "national"))

example : Spec.pre { documents := [{ title := "National Law", content := "Legal provisions" }], nationalLegislation := "Some law" } ∧ Spec.post { documents := [{ title := "National Law", content := "Legal provisions" }], nationalLegislation := "Some law" } { vcd := [] } := by
  unfold Spec; decide
