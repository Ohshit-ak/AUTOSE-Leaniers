import ContractForge
open ContractForge

-- 4.14.2/S2: The Qualification Methods applied to the software shall include test, demonstration, analysis, and inspection (T, D, A, I).
-- compiles: True · rejects_bad_example: True · checked: True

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
