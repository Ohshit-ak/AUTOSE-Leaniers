import ContractForge
open ContractForge

-- 2.12/S1: The telescope and instrument software shall contain built-in test (BIT) facilities to verify Gemini 8m Telescopes system and Gemini 8m Telescopes software performances.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  telescopeSystem : String
  telescopeSoftware : String
  deriving DecidableEq, Repr

structure Output where
  bitStatus : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.telescopeSystem ≠ "" ∧ i.telescopeSoftware ≠ ""
  post := fun i o => o.bitStatus = "BIT facilities verified system and software performances"

example : Spec.pre { telescopeSystem := "Gemini 8m Telescopes system", telescopeSoftware := "Gemini 8m Telescopes software" } ∧
          Spec.post { telescopeSystem := "Gemini 8m Telescopes system", telescopeSoftware := "Gemini 8m Telescopes software" }
                    { bitStatus := "BIT facilities verified system and software performances" } := by
  unfold Spec; decide
