import ContractForge
open ContractForge

-- 2.2.6.10/S1: Systems supporting OM must store data about laboratory results.
-- compiles: True · rejects_bad_example: None · checked: False

structure Specimen where
  id          : Nat
  patientId   : Nat
  collectionDate : String
  result      : String
  status      : String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.Nodup
  post := fun i o => o.specimens = i.specimens.filter (fun s => s.result ≠ "" ∧ s.status ∈ ["Pending", "Completed"])

example : Spec.pre { specimens := [{ id := 1, patientId := 101, collectionDate := "2023-01-01", result := "", status := "Pending" },
                                    { id := 2, patientId := 102, collectionDate := "2023-01-02", result := "", status := "Pending" }] } ∧
          Spec.post { specimens := [{ id := 1, patientId := 101, collectionDate := "2023-01-01", result := "Positive", status := "Completed" },
                                     { id := 2, patientId := 102, collectionDate := "2023-01-02", result := "Negative", status := "Completed" }] }
                    { specimens := [{ id := 1, patientId := 101, collectionDate := "2023-01-01", result := "Positive", status := "Completed" },
                                    { id := 2, patientId := 102, collectionDate := "2023-01-02", result := "Negative", status := "Completed" }] } := by
  unfold Spec; decide
