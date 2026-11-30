import ContractForge
open ContractForge

-- 2.5.3/S1: Systems supporting OM must be able to create and send messages for laboratory test requests.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sent := true, message := { patientID := x.patientID, testType := x.testType, requestingLab := x.requestingLab, sendingLab := x.sendingLab, sentAt := x.sentAt } }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
