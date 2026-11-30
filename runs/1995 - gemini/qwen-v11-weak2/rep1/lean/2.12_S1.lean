import ContractForge
open ContractForge

-- 2.12/S1: The telescope and instrument software shall contain built-in test (BIT) facilities to verify Gemini 8m Telescopes system and Gemini 8m Telescopes software performances.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  telescopeSystem : String
  telescopeSoftware : String
  deriving DecidableEq, Repr

structure Output where
  bitResult : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.telescopeSystem ≠ "" ∧ i.telescopeSoftware ≠ ""
  post := fun i o => o.bitResult = "PASS" ↔ 
                     (i.telescopeSystem = "Gemini 8m Telescopes system" ∧ 
                      i.telescopeSoftware = "Gemini 8m Telescopes software")

example : Spec.pre { telescopeSystem := "Gemini 8m Telescopes system",
                     telescopeSoftware := "Gemini 8m Telescopes software" } ∧
          Spec.post { telescopeSystem := "Gemini 8m Telescopes system",
                      telescopeSoftware := "Gemini 8m Telescopes software" }
                    { bitResult := "PASS" } := by
  unfold Spec; decide
