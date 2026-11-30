import ContractForge
open ContractForge

-- 2.5.3/S1: Systems supporting OM must be able to create and send messages for laboratory test requests.

-- L0 spec

structure TestRequest where
  patientID : Nat
  testCode  : String
  priority  : Nat
  deriving DecidableEq, Repr

structure Message where
  patientID : Nat
  testCode  : String
  priority  : Nat
  sent      : Bool
  deriving DecidableEq, Repr

structure Input where
  requests : List TestRequest
  deriving DecidableEq, Repr

structure Output where
  messages : List Message
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.requests.Nodup
  post := fun i o => o.messages.length = i.requests.length ∧
                     ∀ r ∈ i.requests, ∃ m ∈ o.messages, m.patientID = r.patientID ∧
                     m.testCode = r.testCode ∧ m.priority = r.priority ∧ m.sent = true

example : Spec.pre { requests := [{ patientID := 123, testCode := "A1", priority := 1 },
                                   { patientID := 456, testCode := "B2", priority := 2 }] } ∧
          Spec.post { requests := [{ patientID := 123, testCode := "A1", priority := 1 },
                                    { patientID := 456, testCode := "B2", priority := 2 }] }
                    { messages := [{ patientID := 123, testCode := "A1", priority := 1, sent := true },
                                   { patientID := 456, testCode := "B2", priority := 2, sent := true }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { messages := x.requests.map fun r =>
      { patientID := r.patientID,
        testCode := r.testCode,
        priority := r.priority,
        sent := true }
  }
