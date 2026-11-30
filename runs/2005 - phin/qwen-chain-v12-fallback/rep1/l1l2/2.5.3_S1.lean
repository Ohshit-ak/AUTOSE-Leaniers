import ContractForge
open ContractForge

-- 2.5.3/S1: Systems supporting OM must be able to create and send messages for laboratory test requests.

-- L0 spec

structure TestRequest where
  patientID : String
  testType  : String
  date      : String
  deriving DecidableEq, Repr

structure Input where
  patientID : String
  testType  : String
  date      : String
  message   : String
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.patientID ≠ "" ∧ i.testType ≠ "" ∧ i.date ≠ ""
  post := fun i o => o.sent = true ↔
    (i.message = "Test request for patient " ++ i.patientID ++ " with test type " ++ i.testType ++ " on " ++ i.date ++ " sent successfully.")

example : Spec.pre { patientID := "12345", testType := "BloodTest", date := "2023-10-01", message := "Test request for patient 12345 with test type BloodTest on 2023-10-01 sent successfully." } ∧
          Spec.post { patientID := "12345", testType := "BloodTest", date := "2023-10-01", message := "Test request for patient 12345 with test type BloodTest on 2023-10-01 sent successfully." }
                    { sent := true, message := "Test request for patient 12345 with test type BloodTest on 2023-10-01 sent successfully." } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sent := decide ((x.message = "Test request for patient " ++ x.patientID ++ " with test type " ++ x.testType ++ " on " ++ x.date ++ " sent successfully.")),
    message := x.message }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
