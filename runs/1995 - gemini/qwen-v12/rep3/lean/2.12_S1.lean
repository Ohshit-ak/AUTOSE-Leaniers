import ContractForge
open ContractForge

-- 2.12/S1: The telescope and instrument software shall contain built-in test (BIT) facilities to verify Gemini 8m Telescopes system and Gemini 8m Telescopes software performances.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  telescopeSystem : String
  softwareVersion : String
  deriving DecidableEq, Repr

structure Output where
  testResult : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.telescopeSystem ≠ "" ∧ i.softwareVersion ≠ ""
  post := fun i o => o.testResult = "Pass" ↔
    (i.telescopeSystem = "Gemini 8m Telescopes" ∧ i.softwareVersion = "BIT")

example : Spec.pre { telescopeSystem := "Gemini 8m Telescopes", softwareVersion := "BIT" } ∧
          Spec.post { telescopeSystem := "Gemini 8m Telescopes", softwareVersion := "BIT" }
                    { testResult := "Pass" } := by
  unfold Spec; decide
