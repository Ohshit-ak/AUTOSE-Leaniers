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
  testRequests : List TestRequest
  results      : List LaboratoryResult
  deriving DecidableEq, Repr

structure Output where
  testRequests : List TestRequest
  results      : List LaboratoryResult
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.testRequests.Nodup && i.results.Nodup
  post := fun i o => o.testRequests = i.testRequests ∧
                     o.results.length = i.results.length ∧
                     ∀ r ∈ o.results, ∃ t ∈ i.testRequests, r.specimenId = t.specimenId ∧ r.testType = t.testType

example : Spec.pre { testRequests := [{ specimenId := 1, testType := "Virus" }],
                     results := [{ specimenId := 1, testType := "Virus", result := "Positive" }] } ∧
          Spec.post { testRequests := [{ specimenId := 1, testType := "Virus" }],
                      results := [{ specimenId := 1, testType := "Virus", result := "Positive" }] }
                    { testRequests := [{ specimenId := 1, testType := "Virus" }],
                      results := [{ specimenId := 1, testType := "Virus", result := "Positive" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { testRequests := x.testRequests,
    results := x.results.filter (fun r => ∃ t ∈ x.testRequests, r.specimenId = t.specimenId ∧ r.testType = t.testType)
      ++ x.results.filter (fun r => ¬∃ t ∈ x.testRequests, r.specimenId = t.specimenId ∧ r.testType = t.testType).map (fun r => { specimenId := r.specimenId, testType := r.testType, result := "Not Found" })
  }
