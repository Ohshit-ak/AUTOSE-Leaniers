import ContractForge
open ContractForge

-- 2.5.3/S1: Systems supporting OM must be able to create and send messages for laboratory test requests.
-- compiles: True · rejects_bad_example: True · checked: True

structure TestRequest where
  patientID : Nat
  testType  : String
  requestingLab : String
  deriving DecidableEq, Repr

structure Message where
  patientID : Nat
  testType  : String
  requestingLab : String
  sendingLab : String
  sentAt : Nat
  deriving DecidableEq, Repr

structure Input where
  patientID : Nat
  testType  : String
  requestingLab : String
  sendingLab : String
  sentAt : Nat
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  message : Message
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.patientID ≠ 0 ∧ i.testType ≠ "" ∧ i.requestingLab ≠ "" ∧ i.sendingLab ≠ ""
  post := fun i o => o.sent = true ↔
    (o.message.patientID = i.patientID) ∧
    (o.message.testType = i.testType) ∧
    (o.message.requestingLab = i.requestingLab) ∧
    (o.message.sendingLab = i.sendingLab) ∧
    (o.message.sentAt = i.sentAt)

example : Spec.pre { patientID := 1234, testType := "flu", requestingLab := "LabA", sendingLab := "LabB", sentAt := 1628371200 } ∧
          Spec.post { patientID := 1234, testType := "flu", requestingLab := "LabA", sendingLab := "LabB", sentAt := 1628371200 }
                    { sent := true, message := { patientID := 1234, testType := "flu", requestingLab := "LabA", sendingLab := "LabB", sentAt := 1628371200 } } := by
  unfold Spec; decide
