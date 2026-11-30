import ContractForge
open ContractForge

-- 2.2.6.6/S1: Systems supporting OM must be able to create a laboratory test request for a specimen/sample or group of specimens/samples.
-- compiles: False · rejects_bad_example: None · checked: False

structure Specimen where
  id          : Nat
  patientName : String
  testType    : String
  deriving DecidableEq, Repr

structure LabRequest where
  specimenId : Nat
  testType   : String
  requested  : Bool
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  testType  : String
  deriving DecidableEq, Repr

structure Output where
  requests : List LabRequest
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.Nodup ∧ i.testType ≠ ""
  post := fun i o => (o.requests.length = i.specimens.length ∧
                      ∀ s ∈ i.specimens, ∃ r ∈ o.requests, r.specimenId = s.id ∧ r.testType = i.testType ∧ r.requested = true)

example : Spec.pre { specimens := [{ id := 1, patientName := "Alice", testType := "flu" },
                                    { id := 2, patientName := "Bob", testType := "flu" }],
                     testType := "flu" } ∧
          Spec.post { specimens := [{ id := 1, patientName := "Alice", testType := "flu" },
                                    { id := 2, patientName := "Bob", testType := "flu" }],
                     testType := "flu" }
                    { requests := [{ specimenId := 1, testType := "flu", requested := true },
                                   { specimenId := 2, testType := "flu", requested := true }] } := by
  unfold Spec; decide
