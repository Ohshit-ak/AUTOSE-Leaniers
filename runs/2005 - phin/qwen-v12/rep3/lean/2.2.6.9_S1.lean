import ContractForge
open ContractForge

-- 2.2.6.9/S1: Systems supporting OM must be able to store laboratory result(s) and link the result(s) to the original laboratory test request.
-- compiles: True · rejects_bad_example: True · checked: True

structure TestRequest where
  specimenId : String
  testType   : String
  deriving DecidableEq, Repr

structure LaboratoryResult where
  specimenId : String
  testType   : String
  result     : String
  deriving DecidableEq, Repr

structure Input where
  specimenId : String
  testType   : String
  results    : List LaboratoryResult
  deriving DecidableEq, Repr

structure Output where
  specimenId : String
  testType   : String
  results    : List LaboratoryResult
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimenId ≠ "" ∧ i.testType ≠ ""
  post := fun i o => o.specimenId = i.specimenId ∧
                     o.testType = i.testType ∧
                     o.results.length = i.results.length ∧
                     ∀ r ∈ o.results, ∃ r' ∈ i.results, r.specimenId = r'.specimenId ∧
                     r.testType = r'.testType ∧ r.result = r'.result

example : Spec.pre { specimenId := "S12345", testType := "Virus", results := [{ specimenId := "S12345", testType := "Virus", result := "Positive" }] } ∧
          Spec.post { specimenId := "S12345", testType := "Virus", results := [{ specimenId := "S12345", testType := "Virus", result := "Positive" }] }
                    { specimenId := "S12345", testType := "Virus", results := [{ specimenId := "S12345", testType := "Virus", result := "Positive" }] } := by
  unfold Spec; decide
