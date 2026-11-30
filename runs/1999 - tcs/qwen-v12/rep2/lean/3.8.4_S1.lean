import ContractForge
open ContractForge

-- 3.8.4/S1: All TCS users, operators, maintainers and other personnel having access to TCS shall be cleared to the highest sensitivity of the data that the TCS processes, stores and transfers. [SSS369] Additional local site procedures shall be developed to prevent the intentional or unintentional disclosure of sensitive information to unauthorized individuals. [SSS370] A training program consisting of an initial security training and awareness briefing covering AIS security in general but also tailored to the TCS shall be developed. [SSS371]
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  personnel : List String
  dataSensitivity : List Nat
  trainingCompleted : Bool
  deriving DecidableEq, Repr

structure Output where
  personnel : List String
  dataSensitivity : List Nat
  trainingCompleted : Bool
  deriving DecidableEq, Repr

-- A person is cleared to the highest sensitivity of the data if their sensitivity level is less than or equal to the data's sensitivity level.
def IsCleared (person : String) (dataSensitivity : Nat) (personnelData : List (String × Nat)) : Bool :=
  ∃ (p, s) ∈ personnelData, p = person ∧ s ≤ dataSensitivity

def Spec : Contract Input Output where
  pre  := fun i => i.personnel ≠ [] ∧ i.dataSensitivity.Nodup
  post := fun i o =>
    (∀ p ∈ i.personnel, IsCleared p (i.dataSensitivity.max) i.personnelData) ∧
    (o.personnel = i.personnel ∧ o.dataSensitivity = i.dataSensitivity ∧ o.trainingCompleted = i.trainingCompleted)

example : Spec.pre { personnel := ["Alice", "Bob"], dataSensitivity := [5, 7], personnelData := [("Alice", 5), ("Bob", 7), ("Charlie", 3)] } ∧
          Spec.post { personnel := ["Alice", "Bob"], dataSensitivity := [5, 7], personnelData := [("Alice", 5), ("Bob", 7), ("Charlie", 3)] }
                    { personnel := ["Alice", "Bob"], dataSensitivity := [5, 7], trainingCompleted := true } := by
  unfold Spec; decide
