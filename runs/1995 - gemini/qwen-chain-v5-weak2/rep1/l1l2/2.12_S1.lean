import ContractForge
open ContractForge

-- 2.12/S1: The telescope and instrument software shall contain built-in test (BIT) facilities to verify Gemini 8m Telescopes system and Gemini 8m Telescopes software performances.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { bitResult := if (x.telescopeSystem = "Gemini 8m Telescopes system" ∧ 
                      x.telescopeSoftware = "Gemini 8m Telescopes software") then "PASS" else "FAIL" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
