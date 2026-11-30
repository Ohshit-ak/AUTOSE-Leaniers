import ContractForge
open ContractForge

-- 3.14/S3: TCS training and training support shall include the processes, procedures, techniques, training devices and equipment to train civilian, active duty and reserve military personnel to operate and support the TCS system. [SSS491] This will include: individual and crew training; new equipment training; initial, formal, and on-the-job training.

-- L0 spec

structure Input where
  personnelType : String
  trainingType  : String
  deriving DecidableEq, Repr

structure Output where
  trained : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.personnelType ∈ ["civilian", "active duty", "reserve military"] ∧
                   i.trainingType ∈ ["individual", "crew", "new equipment", "initial", "formal", "on-the-job"]
  post := fun i o => o.trained = true ↔
                     (i.personnelType = "civilian" →
                      (i.trainingType = "individual" ∨ i.trainingType = "crew" ∨
                       i.trainingType = "new equipment" ∨ i.trainingType = "initial" ∨
                       i.trainingType = "formal" ∨ i.trainingType = "on-the-job")) ∧
                     (i.personnelType = "active duty" →
                      (i.trainingType = "individual" ∨ i.trainingType = "crew" ∨
                       i.trainingType = "new equipment" ∨ i.trainingType = "initial" ∨
                       i.trainingType = "formal" ∨ i.trainingType = "on-the-job")) ∧
                     (i.personnelType = "reserve military" →
                      (i.trainingType = "individual" ∨ i.trainingType = "crew" ∨
                       i.trainingType = "new equipment" ∨ i.trainingType = "initial" ∨
                       i.trainingType = "formal" ∨ i.trainingType = "on-the-job") ∧
                      (i.trainingType = "new equipment" →
                       (i.personnelType = "civilian" ∨ i.personnelType = "active duty")))

example : Spec.pre { personnelType := "reserve military", trainingType := "new equipment" } ∧
          Spec.post { personnelType := "reserve military", trainingType := "new equipment" }
                    { trained := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { trained := decide ((x.personnelType = "civilian" →
                      (x.trainingType = "individual" ∨ x.trainingType = "crew" ∨
                       x.trainingType = "new equipment" ∨ x.trainingType = "initial" ∨
                       x.trainingType = "formal" ∨ x.trainingType = "on-the-job")) ∧
                     (x.personnelType = "active duty" →
                      (x.trainingType = "individual" ∨ x.trainingType = "crew" ∨
                       x.trainingType = "new equipment" ∨ x.trainingType = "initial" ∨
                       x.trainingType = "formal" ∨ x.trainingType = "on-the-job")) ∧
                     (x.personnelType = "reserve military" →
                      (x.trainingType = "individual" ∨ x.trainingType = "crew" ∨
                       x.trainingType = "new equipment" ∨ x.trainingType = "initial" ∨
                       x.trainingType = "formal" ∨ x.trainingType = "on-the-job") ∧
                      (x.trainingType = "new equipment" →
                       (x.personnelType = "civilian" ∨ x.personnelType = "active duty")))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
