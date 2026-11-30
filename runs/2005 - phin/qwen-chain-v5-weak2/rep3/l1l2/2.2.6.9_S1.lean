import ContractForge
open ContractForge

-- 2.2.6.9/S1: Systems supporting OM must be able to store laboratory result(s) and link the result(s) to the original laboratory test request.

-- L0 spec

structure TestRequest where
  specimenId : Nat
  testType   : String
  deriving DecidableEq, Repr

structure LaboratoryResult where
  specimenId : Nat
  testType   : String
  result     : String
  deriving DecidableEq, Repr

structure Input where
  specimenId : Nat
  testType   : String
  results    : List LaboratoryResult
  deriving DecidableEq, Repr

structure Output where
  specimenId : Nat
  testType   : String
  results    : List LaboratoryResult
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimenId ≠ 0 ∧ i.testType ≠ ""
  post := fun i o => o.specimenId = i.specimenId ∧
                     o.testType = i.testType ∧
                     o.results.length = i.results.length ∧
                     ∀ r ∈ o.results, ∃ r' ∈ i.results, r.specimenId = r'.specimenId ∧
                     r.testType = r'.testType ∧ r.result = r'.result

example : Spec.pre { specimenId := 1, testType := "test1", results := [{ specimenId := 1, testType := "test1", result := "positive" }] } ∧
          Spec.post { specimenId := 1, testType := "test1", results := [{ specimenId := 1, testType := "test1", result := "positive" }] }
                    { specimenId := 1, testType := "test1", results := [{ specimenId := 1, testType := "test1", result := "positive" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { specimenId := x.specimenId,
    testType := x.testType,
    results := x.results.filter (fun r => ∃ r' ∈ x.results, r.specimenId = r'.specimenId ∧ r.testType = r'.testType ∧ r.result = r'.result) }
