import ContractForge
open ContractForge

-- 2.12/S1: The telescope and instrument software shall contain built-in test (BIT) facilities to verify Gemini 8m Telescopes system and Gemini 8m Telescopes software performances.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  telescopeSystem : String
  telescopeSoftware : String
  expectedSystem : String
  expectedSoftware : String
  deriving DecidableEq, Repr

structure Output where
  testPassed : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.telescopeSystem ≠ "" ∧ i.telescopeSoftware ≠ ""
  post := fun i o => (o.testPassed = true ↔
    (i.telescopeSystem = i.expectedSystem ∧
     i.telescopeSoftware = i.expectedSoftware)) ∧
    (o.testPassed = false ↔
    (i.telescopeSystem ≠ i.expectedSystem ∨
     i.telescopeSoftware ≠ i.expectedSoftware))

example : Spec.pre { telescopeSystem := "Gemini 8m Telescopes system", telescopeSoftware := "Gemini 8m Telescopes software", expectedSystem := "Gemini 8m Telescopes system", expectedSoftware := "Gemini 8m Telescopes software" } ∧ Spec.post { telescopeSystem := "Gemini 8m Telescopes system", telescopeSoftware := "Gemini 8m Telescopes software", expectedSystem := "Gemini 8m Telescopes system", expectedSoftware := "Gemini 8m Telescopes software" } { testPassed := true, message := "Test passed" } := by
  unfold Spec; decide
