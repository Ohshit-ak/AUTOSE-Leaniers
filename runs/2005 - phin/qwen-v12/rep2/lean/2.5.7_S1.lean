import ContractForge
open ContractForge

-- 2.5.7/S1: Systems supporting OM must be able to exchange messages for confirmed, probable and suspect cases, and the other case classifications that are noted in the PHIN message implementation guide, with systems supporting surveillance, early event detection (EED), and other preparedness areas.
-- compiles: True · rejects_bad_example: None · checked: True

structure Case where
  classification : String
  details        : String
  deriving DecidableEq, Repr

structure Input where
  cases : List Case
  deriving DecidableEq, Repr

structure Output where
  cases : List Case
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.Nodup
  post := fun i o => o.cases.length = i.cases.length ∧
                     (∀ c ∈ o.cases, c.classification ∈ ["confirmed", "probable", "suspect", "other"] ∧
                      c.details ≠ "" ∧
                      ∃ ci ∈ i.cases, ci.classification = c.classification ∧ ci.details = c.details)

example : Spec.pre { cases := [{ classification := "confirmed", details := "details1" },
                               { classification := "probable", details := "details2" },
                               { classification := "suspect", details := "details3" },
                               { classification := "other", details := "details4" }] } ∧
          Spec.post { cases := [{ classification := "confirmed", details := "details1" },
                                 { classification := "probable", details := "details2" },
                                 { classification := "suspect", details := "details3" },
                                 { classification := "other", details := "details4" }] }
                    { cases := [{ classification := "confirmed", details := "details1" },
                                { classification := "probable", details := "details2" },
                                { classification := "suspect", details := "details3" },
                                { classification := "other", details := "details4" }] } := by
  unfold Spec; decide
