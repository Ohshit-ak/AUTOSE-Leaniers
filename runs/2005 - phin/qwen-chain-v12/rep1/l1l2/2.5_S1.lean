import ContractForge
open ContractForge

-- 2.5/S1: SYSTEM INTEGRATION AND DATA EXCHANGE Systems integration requirements specific to systems supporting OM are included in the section below and describe the types of data that OM should be able to send and receive.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { receivedOutbreakId := x.outbreakId,
    receivedAffectedArea := x.affectedArea,
    receivedPatientCount := x.patientCount,
    receivedStatus := if x.status = "IN PROGRESS" then "IN PROGRESS" else "NOT IN PROGRESS" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
