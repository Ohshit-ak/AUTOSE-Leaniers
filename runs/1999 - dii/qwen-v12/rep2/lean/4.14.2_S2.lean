import ContractForge
open ContractForge

-- 4.14.2/S2: The Qualification Methods applied to the software shall include test, demonstration, analysis, and inspection (T, D, A, I).
-- compiles: True · rejects_bad_example: True · checked: True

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
