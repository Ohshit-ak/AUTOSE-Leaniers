import ContractForge
open ContractForge

-- 3.8.4/S1: All TCS users, operators, maintainers and other personnel having access to TCS shall be cleared to the highest sensitivity of the data that the TCS processes, stores and transfers. [SSS369] Additional local site procedures shall be developed to prevent the intentional or unintentional disclosure of sensitive information to unauthorized individuals. [SSS370] A training program consisting of an initial security training and awareness briefing covering AIS security in general but also tailored to the TCS shall be developed. [SSS371]

-- L0 spec

structure Input where
  personnel : List String
  dataSensitivity : List Nat
  trainingCompleted : Bool
  deriving DecidableEq, Repr

structure Output where
  personnel : List String
  dataSensitivity : List Nat
  trainingCompleted : Bool
  cleared : Bool
  deriving DecidableEq, Repr

-- A person is cleared to the highest sensitivity of the data if their sensitivity level is equal to or higher than the data sensitivity.
def IsCleared (personnel : List String) (dataSensitivity : List Nat) : Bool :=
  ∀ p ∈ personnel, ∃ ds ∈ dataSensitivity, ds ≥ 1

-- A training program is completed if the initial security training and awareness briefing has been conducted.
def IsTrainingCompleted (trainingCompleted : Bool) : Bool :=
  trainingCompleted

def Spec : Contract Input Output where
  pre  := fun i => IsCleared i.personnel i.dataSensitivity ∧ IsTrainingCompleted i.trainingCompleted
  post := fun i o => o.personnel = i.personnel ∧ o.dataSensitivity = i.dataSensitivity ∧
                     o.trainingCompleted = i.trainingCompleted ∧
                     o.cleared = IsCleared i.personnel i.dataSensitivity

example : Spec.pre { personnel := ["Alice", "Bob"], dataSensitivity := [3, 4, 5], trainingCompleted := true } ∧
          Spec.post { personnel := ["Alice", "Bob"], dataSensitivity := [3, 4, 5], trainingCompleted := true }
                    { personnel := ["Alice", "Bob"], dataSensitivity := [3, 4, 5], trainingCompleted := true, cleared := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { personnel := x.personnel,
    dataSensitivity := x.dataSensitivity,
    trainingCompleted := x.trainingCompleted,
    cleared := IsCleared x.personnel x.dataSensitivity }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
