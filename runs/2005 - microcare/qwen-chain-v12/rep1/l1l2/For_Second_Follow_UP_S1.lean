import ContractForge
open ContractForge

-- For Second Follow UP/S1: The system will have the provision to enter any number of Syndrome, Clinical Examinations, Diagnosis, Lab Test, Drugs and Other Measures in any treatment level based on MSIU treatment master.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { syndrome := x.syndrome,
    clinicalExaminations := x.clinicalExaminations,
    diagnosis := x.diagnosis,
    labTests := x.labTests,
    drugs := x.drugs,
    otherMeasures := x.otherMeasures,
    treatmentLevel := x.treatmentLevel }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
