import ContractForge
open ContractForge

-- 2.3.1.1/S1: Electronic questionnaires must be developed and validated.

-- L0 spec

structure Questionnaire where
  id         : Nat
  title      : String
  questions  : List String
  answers    : List String
  deriving DecidableEq, Repr

structure Input where
  questionnaires : List Questionnaire
  deriving DecidableEq, Repr

structure Output where
  validated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.questionnaires.Nodup
  post := fun i o => o.validated = true ↔
    ∃ q ∈ i.questionnaires, q.questions.Nodup ∧ q.answers.Nodup

example : Spec.pre { questionnaires := [{ id := 1, title := "Q1", questions := ["Q1.1", "Q1.2"], answers := ["A1.1", "A1.2"] },
                                          { id := 2, title := "Q2", questions := ["Q2.1"], answers := ["A2.1"] }] } ∧
          Spec.post { questionnaires := [{ id := 1, title := "Q1", questions := ["Q1.1", "Q1.2"], answers := ["A1.1", "A1.2"] },
                                          { id := 2, title := "Q2", questions := ["Q2.1"], answers := ["A2.1"] }] }
                    { validated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { validated := decide (∃ q ∈ x.questionnaires, q.questions.Nodup ∧ q.answers.Nodup) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
