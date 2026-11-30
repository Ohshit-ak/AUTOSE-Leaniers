import ContractForge
open ContractForge

-- 2.2.6.9/S1: Systems supporting OM must be able to store laboratory result(s) and link the result(s) to the original laboratory test request.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { specimenId := x.specimenId,
    testType := x.testType,
    results := x.results.filter (fun r => decide (∃ r' ∈ x.results, r.specimenId = r'.specimenId ∧
                     r.testType = r'.testType ∧ r.result = r'.result)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
