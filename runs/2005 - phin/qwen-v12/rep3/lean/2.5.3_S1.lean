import ContractForge
open ContractForge

-- 2.5.3/S1: Systems supporting OM must be able to create and send messages for laboratory test requests.
-- compiles: False · rejects_bad_example: None · checked: False

structure TestRequest where
  patientID : Nat
  testCode  : String
  urgency    : String
  deriving DecidableEq, Repr

structure Input where
  patientID : Nat
  testCode  : String
  urgency    : String
  messagesSent : Nat
  deriving DecidableEq, Repr

structure Output where
  patientID : Nat
  testCode  : String
  urgency    : String
  messageID : Nat
  messagesSent : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.patientID ≠ 0 ∧ i.testCode ≠ "" ∧ i.urgency ∈ ["Urgent", "Routine"]
  post := fun i o => o.patientID = i.patientID ∧
                     o.testCode = i.testCode ∧
                     o.urgency = i.urgency ∧
                     o.messagesSent = i.messagesSent + 1

example : Spec.pre { patientID := 123, testCode := "TB", urgency := "Urgent" } ∧
          Spec.post { patientID := 123, testCode := "TB", urgency := "Urgent",
                      messageID := 456, messagesSent := 1 } := by
  unfold Spec; decide
