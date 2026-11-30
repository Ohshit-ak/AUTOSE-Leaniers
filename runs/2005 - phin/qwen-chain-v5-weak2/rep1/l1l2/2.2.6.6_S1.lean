import ContractForge
open ContractForge

-- 2.2.6.6/S1: Systems supporting OM must be able to create a laboratory test request for a specimen/sample or group of specimens/samples.

-- L0 spec

structure Specimen where
  id          : Nat
  patientName : String
  testType    : String
  status      : String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  testType  : String
  deriving DecidableEq, Repr

structure Output where
  testRequest : Specimen
  status      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.Nodup ∧ i.testType ≠ ""
  post := fun i o => o.status = "created" ↔
    ∃ s ∈ i.specimens, o.testRequest = { id := s.id, patientName := s.patientName, testType := i.testType, status := "pending" } ∧
    (o.testRequest.id = s.id → o.testRequest.patientName = s.patientName)

example : Spec.pre { specimens := [{ id := 1, patientName := "Alice", testType := "flu", status := "collected" }],
                     testType := "flu" } ∧
          Spec.post { specimens := [{ id := 1, patientName := "Alice", testType := "flu", status := "collected" }],
                      testType := "flu" }
                    { testRequest := { id := 1, patientName := "Alice", testType := "flu", status := "pending" }, status := "created" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { testRequest := x.specimens.filter (fun s => s.testType = x.testType && s.status = "collected") .head,
    status := "created" }
