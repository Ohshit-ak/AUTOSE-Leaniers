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

-- A person is cleared to the highest sensitivity of the data if their sensitivity level is equal to or higher than the data sensitivity.
def IsCleared (personnel : List String) (dataSensitivity : List Nat) : Bool :=
  let maxSensitivity := dataSensitivity.maxOption.getD 0;
  ∀ p ∈ personnel, dataSensitivity.contains maxSensitivity →
    dataSensitivity.count (· = maxSensitivity) = 1 ∧
    dataSensitivity.count (· ≤ maxSensitivity) = personnel.length

def Spec : Contract Input Output where
  pre  := fun i => i.personnel ≠ [] ∧ i.dataSensitivity ≠ []
  post := fun i o => IsCleared i.personnel i.dataSensitivity ∧
                     (o.personnel = i.personnel ∧
                      o.dataSensitivity = i.dataSensitivity ∧
                      o.trainingCompleted = i.trainingCompleted)

example : Spec.pre { personnel := ["Alice", "Bob"], dataSensitivity := [3, 3, 4] } ∧
          Spec.post { personnel := ["Alice", "Bob"], dataSensitivity := [3, 3, 4] }
                    { personnel := ["Alice", "Bob"], dataSensitivity := [3, 3, 4], trainingCompleted := true } := by
  unfold Spec; decide
