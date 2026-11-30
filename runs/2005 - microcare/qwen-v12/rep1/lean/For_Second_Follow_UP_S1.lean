import ContractForge
open ContractForge

-- For Second Follow UP/S1: The system will have the provision to enter any number of Syndrome, Clinical Examinations, Diagnosis, Lab Test, Drugs and Other Measures in any treatment level based on MSIU treatment master.
-- compiles: True · rejects_bad_example: None · checked: True

structure Syndrome where
  code : String
  description : String
  deriving DecidableEq, Repr

structure ClinicalExamination where
  code : String
  description : String
  deriving DecidableEq, Repr

structure Diagnosis where
  code : String
  description : String
  deriving DecidableEq, Repr

structure LabTest where
  code : String
  description : String
  deriving DecidableEq, Repr

structure Drug where
  code : String
  description : String
  deriving DecidableEq, Repr

structure OtherMeasure where
  code : String
  description : String
  deriving DecidableEq, Repr

structure TreatmentLevel where
  level : Nat
  deriving DecidableEq, Repr

structure Input where
  syndrome : List Syndrome
  clinicalExaminations : List ClinicalExamination
  diagnosis : List Diagnosis
  labTests : List LabTest
  drugs : List Drug
  otherMeasures : List OtherMeasure
  treatmentLevel : TreatmentLevel
  deriving DecidableEq, Repr

structure Output where
  syndrome : List Syndrome
  clinicalExaminations : List ClinicalExamination
  diagnosis : List Diagnosis
  labTests : List LabTest
  drugs : List Drug
  otherMeasures : List OtherMeasure
  treatmentLevel : TreatmentLevel
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.syndrome.Nodup ∧ i.clinicalExaminations.Nodup ∧
                   i.diagnosis.Nodup ∧ i.labTests.Nodup ∧
                   i.drugs.Nodup ∧ i.otherMeasures.Nodup
  post := fun i o => o.syndrome = i.syndrome ∧
                      o.clinicalExaminations = i.clinicalExaminations ∧
                      o.diagnosis = i.diagnosis ∧
                      o.labTests = i.labTests ∧
                      o.drugs = i.drugs ∧
                      o.otherMeasures = i.otherMeasures ∧
                      o.treatmentLevel = i.treatmentLevel

example : Spec.pre { syndrome := [{ code := "S1", description := "Syndrome 1" }],
                     clinicalExaminations := [{ code := "C1", description := "Clinical 1" }],
                     diagnosis := [{ code := "D1", description := "Diagnosis 1" }],
                     labTests := [{ code := "L1", description := "Lab 1" }],
                     drugs := [{ code := "D2", description := "Drug 2" }],
                     otherMeasures := [{ code := "O1", description := "Other 1" }],
                     treatmentLevel := { level := 1 } } ∧
          Spec.post { syndrome := [{ code := "S1", description := "Syndrome 1" }],
                      clinicalExaminations := [{ code := "C1", description := "Clinical 1" }],
                      diagnosis := [{ code := "D1", description := "Diagnosis 1" }],
                      labTests := [{ code := "L1", description := "Lab 1" }],
                      drugs := [{ code := "D2", description := "Drug 2" }],
                      otherMeasures := [{ code := "O1", description := "Other 1" }],
                      treatmentLevel := { level := 1 } }
                    { syndrome := [{ code := "S1", description := "Syndrome 1" }],
                      clinicalExaminations := [{ code := "C1", description := "Clinical 1" }],
                      diagnosis := [{ code := "D1", description := "Diagnosis 1" }],
                      labTests := [{ code := "L1", description := "Lab 1" }],
                      drugs := [{ code := "D2", description := "Drug 2" }],
                      otherMeasures := [{ code := "O1", description := "Other 1" }],
                      treatmentLevel := { level := 1 } } := by
  unfold Spec; decide
