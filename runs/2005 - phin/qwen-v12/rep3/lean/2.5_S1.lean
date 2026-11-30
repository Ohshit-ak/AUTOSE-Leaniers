import ContractForge
open ContractForge

-- 2.5/S1: SYSTEM INTEGRATION AND DATA EXCHANGE Systems integration requirements specific to systems supporting OM are included in the section below and describe the types of data that OM should be able to send and receive.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  outbreakData : String
  patientData  : List String
  deriving DecidableEq, Repr

structure Output where
  receivedData : String
  status       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.outbreakData ≠ "" ∧ i.patientData.Nodup
  post := fun i o => (o.status = "Data received and processed" ↔
    o.receivedData = i.outbreakData ∧ i.patientData.all (fun p => o.receivedData.contains p)) ∧
    (o.status = "Data not received" ↔ o.receivedData = "")

example : Spec.pre { outbreakData := "Outbreak123", patientData := ["Patient1", "Patient2"] } ∧ Spec.post { outbreakData := "Outbreak123", patientData := ["Patient1", "Patient2"] } { receivedData := "", status := "Data not received" } := by
  unfold Spec; decide
