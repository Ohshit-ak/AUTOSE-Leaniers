import ContractForge
open ContractForge

-- For Second Follow UP/S1: The system will have the provision to enter any number of Syndrome, Clinical Examinations, Diagnosis, Lab Test, Drugs and Other Measures in any treatment level based on MSIU treatment master.

-- L0 spec

structure Syndrome where
  id : Nat
  description : String
  deriving DecidableEq, Repr

structure ClinicalExamination where
  id : Nat
  description : String
  deriving DecidableEq, Repr

structure Diagnosis where
  id : Nat
  description : String
  deriving DecidableEq, Repr

structure LabTest where
  id : Nat
  description : String
  deriving DecidableEq, Repr

structure Drug where
  id : Nat
  description : String
  deriving DecidableEq, Repr

structure OtherMeasure where
  id : Nat
  description : String
  deriving DecidableEq, Repr

structure Input where
  syndromes : List Syndrome
  clinicalExaminations : List ClinicalExamination
  diagnoses : List Diagnosis
  labTests : List LabTest
  drugs : List Drug
  otherMeasures : List OtherMeasure
  treatmentLevel : Nat
  deriving DecidableEq, Repr

structure Output where
  syndromes : List Syndrome
  clinicalExaminations : List ClinicalExamination
  diagnoses : List Diagnosis
  labTests : List LabTest
  drugs : List Drug
  otherMeasures : List OtherMeasure
  treatmentLevel : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.treatmentLevel > 0
  post := fun i o => o.syndromes = i.syndromes ∧
                     o.clinicalExaminations = i.clinicalExaminations ∧
                     o.diagnoses = i.diagnoses ∧
                     o.labTests = i.labTests ∧
                     o.drugs = i.drugs ∧
                     o.otherMeasures = i.otherMeasures ∧
                     o.treatmentLevel = i.treatmentLevel

example : Spec.pre { syndromes := [{ id := 1, description := "Fever" }],
                     clinicalExaminations := [{ id := 2, description := "BP" }],
                     diagnoses := [{ id := 3, description := "Flu" }],
                     labTests := [{ id := 4, description := "WBC" }],
                     drugs := [{ id := 5, description := "Paracetamol" }],
                     otherMeasures := [{ id := 6, description := "Rest" }],
                     treatmentLevel := 1 } ∧
          Spec.post { syndromes := [{ id := 1, description := "Fever" }],
                      clinicalExaminations := [{ id := 2, description := "BP" }],
                      diagnoses := [{ id := 3, description := "Flu" }],
                      labTests := [{ id := 4, description := "WBC" }],
                      drugs := [{ id := 5, description := "Paracetamol" }],
                      otherMeasures := [{ id := 6, description := "Rest" }],
                      treatmentLevel := 1 }
                    { syndromes := [{ id := 1, description := "Fever" }],
                       clinicalExaminations := [{ id := 2, description := "BP" }],
                       diagnoses := [{ id := 3, description := "Flu" }],
                       labTests := [{ id := 4, description := "WBC" }],
                       drugs := [{ id := 5, description := "Paracetamol" }],
                       otherMeasures := [{ id := 6, description := "Rest" }],
                       treatmentLevel := 1 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { syndromes := x.syndromes,
    clinicalExaminations := x.clinicalExaminations,
    diagnoses := x.diagnoses,
    labTests := x.labTests,
    drugs := x.drugs,
    otherMeasures := x.otherMeasures,
    treatmentLevel := x.treatmentLevel }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
