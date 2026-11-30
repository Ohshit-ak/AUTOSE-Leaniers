import ContractForge
open ContractForge

-- 4.14.2/S2: The Qualification Methods applied to the software shall include test, demonstration, analysis, and inspection (T, D, A, I).

-- L0 spec

-- IMPL: T, D, A, I

structure Input where
  testResults : List String
  demonstrationResults : List String
  analysisResults : List String
  inspectionResults : List String
  deriving DecidableEq, Repr

structure Output where
  qualificationMethods : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.testResults.Nodup ∧ i.demonstrationResults.Nodup ∧
                  i.analysisResults.Nodup ∧ i.inspectionResults.Nodup
  post := fun i o => o.qualificationMethods = i.testResults ++ i.demonstrationResults ++ i.analysisResults ++ i.inspectionResults

example : Spec.pre { testResults := ["T1", "T2"], demonstrationResults := ["D1"], analysisResults := ["A1"], inspectionResults := ["I1"] } ∧
          Spec.post { testResults := ["T1", "T2"], demonstrationResults := ["D1"], analysisResults := ["A1"], inspectionResults := ["I1"] }
                    { qualificationMethods := ["T1", "T2", "D1", "A1", "I1"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { qualificationMethods := x.testResults ++ x.demonstrationResults ++ x.analysisResults ++ x.inspectionResults }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
