import ContractForge
open ContractForge

-- 2.5.3/S1: Systems supporting OM must be able to create and send messages for laboratory test requests.
-- compiles: True · rejects_bad_example: True · checked: True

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
