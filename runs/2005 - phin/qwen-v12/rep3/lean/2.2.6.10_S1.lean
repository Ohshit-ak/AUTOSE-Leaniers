import ContractForge
open ContractForge

-- 2.2.6.10/S1: Systems supporting OM must store data about laboratory results.
-- compiles: True · rejects_bad_example: True · checked: True

structure Specimen where
  id          : Nat
  collectionDate : Nat
  laboratory  : String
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
  pre  := fun i => i.specimens.Nodup ∧
                 ∀ s ∈ i.specimens, s.result ≠ "" ∧
                 s.status ∈ ["Pending", "Positive", "Negative"]
  post := fun i o => o.specimens = i.specimens.filter (fun s => s.result ≠ "" ∧ s.status ∈ ["Pending", "Positive", "Negative"])

example : Spec.pre { specimens := [{ id := 1, collectionDate := 20230101, laboratory := "Lab1", result := "Positive", status := "Positive" },
                                    { id := 2, collectionDate := 20230102, laboratory := "Lab2", result := "Negative", status := "Negative" }] } ∧
          Spec.post { specimens := [{ id := 1, collectionDate := 20230101, laboratory := "Lab1", result := "Positive", status := "Positive" },
                                     { id := 2, collectionDate := 20230102, laboratory := "Lab2", result := "Negative", status := "Negative" }] }
                    { specimens := [{ id := 1, collectionDate := 20230101, laboratory := "Lab1", result := "Positive", status := "Positive" },
                                    { id := 2, collectionDate := 20230102, laboratory := "Lab2", result := "Negative", status := "Negative" }] } := by
  unfold Spec; decide
