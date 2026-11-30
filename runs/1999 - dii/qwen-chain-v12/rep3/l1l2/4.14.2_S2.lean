import ContractForge
open ContractForge

-- 4.14.2/S2: The Qualification Methods applied to the software shall include test, demonstration, analysis, and inspection (T, D, A, I).

-- L0 spec

-- IMPL: TDAI (Test, Demonstration, Analysis, Inspection)

structure Input where
  testResults : List String
  demonstrationResults : List String
  analysisResults : List String
  inspectionResults : List String
  deriving DecidableEq, Repr

structure Output where
  qualified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.testResults.Nodup ∧ i.demonstrationResults.Nodup ∧
                  i.analysisResults.Nodup ∧ i.inspectionResults.Nodup
  post := fun i o => o.qualified = true ↔
    (i.testResults.all (fun s => s = "pass") ∧
     i.demonstrationResults.all (fun s => s = "pass") ∧
     i.analysisResults.all (fun s => s = "pass") ∧
     i.inspectionResults.all (fun s => s = "pass"))

example : Spec.pre { testResults := ["pass"], demonstrationResults := ["pass"],
                     analysisResults := ["pass"], inspectionResults := ["pass"] } ∧
          Spec.post { testResults := ["pass"], demonstrationResults := ["pass"],
                      analysisResults := ["pass"], inspectionResults := ["pass"] }
                    { qualified := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { qualified := decide ((x.testResults.all (fun s => s = "pass") ∧
     x.demonstrationResults.all (fun s => s = "pass") ∧
     x.analysisResults.all (fun s => s = "pass") ∧
     x.inspectionResults.all (fun s => s = "pass"))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
