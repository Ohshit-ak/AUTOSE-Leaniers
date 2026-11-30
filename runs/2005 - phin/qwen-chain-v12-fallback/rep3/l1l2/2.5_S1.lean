import ContractForge
open ContractForge

-- 2.5/S1: SYSTEM INTEGRATION AND DATA EXCHANGE Systems integration requirements specific to systems supporting OM are included in the section below and describe the types of data that OM should be able to send and receive.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { receivedData := if x.outbreakData = "" then "" else x.outbreakData,
    status := if x.outbreakData = "" then "Data not received" else
      if x.patientData.Nodup then "Data received and processed"
      else "Data not received" }
