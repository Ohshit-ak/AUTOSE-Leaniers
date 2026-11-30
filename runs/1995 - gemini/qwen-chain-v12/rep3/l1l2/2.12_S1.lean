import ContractForge
open ContractForge

-- 2.12/S1: The telescope and instrument software shall contain built-in test (BIT) facilities to verify Gemini 8m Telescopes system and Gemini 8m Telescopes software performances.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { testResult := if (x.telescopeSystem = "Gemini 8m Telescopes" ∧ x.softwareVersion = "BIT") then "Pass" else "Fail" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
