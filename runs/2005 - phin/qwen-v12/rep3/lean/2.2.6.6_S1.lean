import ContractForge
open ContractForge

-- 2.2.6.6/S1: Systems supporting OM must be able to create a laboratory test request for a specimen/sample or group of specimens/samples.
-- compiles: True · rejects_bad_example: False · checked: False

structure Specimen where
  id       : Nat
  code     : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  testType  : String
  deriving DecidableEq, Repr

structure Output where
  request  : String
  status   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.Nodup ∧ i.testType ≠ ""
  post := fun i o => o.request ≠ "" ∧
                     (o.status = "created" ↔
                      ∃ s ∈ i.specimens, s.status = "collected" ∧
                      (s.code = i.testType ∨ i.testType = "group"))

example : Spec.pre { specimens := [{ id := 1, code := "A1", status := "collected" },
                                    { id := 2, code := "B2", status := "collected" }],
                     testType := "A1" } ∧
          Spec.post { specimens := [{ id := 1, code := "A1", status := "collected" },
                                    { id := 2, code := "B2", status := "collected" }],
                      testType := "A1" }
                    { request := "Test request for A1 created", status := "created" } := by
  unfold Spec; decide
