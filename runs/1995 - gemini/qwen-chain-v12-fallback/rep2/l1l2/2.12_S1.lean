import ContractForge
open ContractForge

-- 2.12/S1: The telescope and instrument software shall contain built-in test (BIT) facilities to verify Gemini 8m Telescopes system and Gemini 8m Telescopes software performances.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { testPassed := decide ((x.telescopeSystem = x.expectedSystem ∧
     x.telescopeSoftware = x.expectedSoftware)),
    message := "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
