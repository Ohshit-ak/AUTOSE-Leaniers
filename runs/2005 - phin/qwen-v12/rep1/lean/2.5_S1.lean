import ContractForge
open ContractForge

-- 2.5/S1: SYSTEM INTEGRATION AND DATA EXCHANGE Systems integration requirements specific to systems supporting OM are included in the section below and describe the types of data that OM should be able to send and receive.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  outbreakId : Nat
  affectedArea : String
  patientCount : Nat
  status : String
  deriving DecidableEq, Repr

structure Output where
  receivedOutbreakId : Nat
  receivedAffectedArea : String
  receivedPatientCount : Nat
  receivedStatus : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.outbreakId ≠ 0 ∧ i.affectedArea ≠ "" ∧ 0 < i.patientCount
  post := fun i o => (o.receivedOutbreakId = i.outbreakId) ∧
                     (o.receivedAffectedArea = i.affectedArea) ∧
                     (o.receivedPatientCount = i.patientCount) ∧
                     (o.receivedStatus = "IN PROGRESS" ↔ i.status = "IN PROGRESS")

example : Spec.pre { outbreakId := 1, affectedArea := "New York", patientCount := 5, status := "IN PROGRESS" } ∧
          Spec.post { outbreakId := 1, affectedArea := "New York", patientCount := 5, status := "IN PROGRESS" }
                    { receivedOutbreakId := 1, receivedAffectedArea := "New York", receivedPatientCount := 5, receivedStatus := "IN PROGRESS" } := by
  unfold Spec; decide
