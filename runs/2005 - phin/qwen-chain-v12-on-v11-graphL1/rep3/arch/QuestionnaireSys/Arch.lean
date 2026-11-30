import ContractForge
open ContractForge

-- L1 architecture of QuestionnaireSys (generated; statements by the harness)

-- locked context sha 8318566b1fb4; chain: Questionnaire

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_2_1_1_s1
-- 2.1.1/S1
structure Input where
  dataFields   : List String
  entities     : List String
  entityTypes  : List String
  relationshipTypes : List String
  deriving DecidableEq, Repr

structure Output where
  dataFields   : List String
  entities     : List String
  entityTypes  : List String
  relationshipTypes : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.dataFields = i.dataFields ∧
                     o.entities = i.entities ∧
                     o.entityTypes = i.entityTypes ∧
                     o.relationshipTypes = i.relationshipTypes
end L0_2_1_1_s1

namespace L0_2_3_1_1_s1
-- 2.3.1.1/S1
structure Questionnaire where
  title   : String
  fields  : List String
  answers : List String
  deriving DecidableEq, Repr

structure Input where
  questions : List Questionnaire
  deriving DecidableEq, Repr

structure Output where
  validatedQuestions : List Questionnaire
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.questions.length > 0
  post := fun i o =>
    o.validatedQuestions.length = i.questions.length ∧
    ∀ q ∈ i.questions, q ∈ o.validatedQuestions ∧
    (q.fields.length > 0 ∧ q.answers.length = q.fields.length)
end L0_2_3_1_1_s1

/-- Messages of QuestionnaireSys: a request to and a response from each operation. -/
inductive QuestionnaireSysMsg where
  | req_2_1_1_s1 (i : L0_2_1_1_s1.Input)
  | res_2_1_1_s1 (o : L0_2_1_1_s1.Output)
  | req_2_3_1_1_s1 (i : L0_2_3_1_1_s1.Input)
  | res_2_3_1_1_s1 (o : L0_2_3_1_1_s1.Output)

/-- The system spec of QuestionnaireSys: every L0 spec of the group, one case per operation. -/
def QuestionnaireSysSystemSpec : Contract QuestionnaireSysMsg QuestionnaireSysMsg where
  pre := fun m => match m with
    | .req_2_1_1_s1 i => L0_2_1_1_s1.Spec.pre i
    | .req_2_3_1_1_s1 i => L0_2_3_1_1_s1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_2_1_1_s1 i => ∃ o, m' = .res_2_1_1_s1 o ∧ L0_2_1_1_s1.Spec.post i o
    | .req_2_3_1_1_s1 i => ∃ o, m' = .res_2_3_1_1_s1 o ∧ L0_2_3_1_1_s1.Spec.post i o
    | _ => False

-- ===== component Questionnaire =====

def Questionnaire_pre_2_1_1_s1 (i : L0_2_1_1_s1.Input) : Prop := True
def Questionnaire_post_2_1_1_s1 (i : L0_2_1_1_s1.Input) (o : L0_2_1_1_s1.Output) : Prop :=
  o.dataFields = i.dataFields ∧
  o.entities = i.entities ∧
  o.entityTypes = i.entityTypes ∧
  o.relationshipTypes = i.relationshipTypes

def Questionnaire_pre_2_3_1_1_s1 (i : L0_2_3_1_1_s1.Input) : Prop := i.questions.length > 0
def Questionnaire_post_2_3_1_1_s1 (i : L0_2_3_1_1_s1.Input) (o : L0_2_3_1_1_s1.Output) : Prop := 
  o.validatedQuestions.length = i.questions.length ∧ 
  ∀ q, q ∈ i.questions → q ∈ o.validatedQuestions ∧ 
  (q.fields.length > 0 ∧ q.answers.length = q.fields.length)

/-- Component Questionnaire: owns 2.1.1/S1, 2.3.1.1/S1. -/
def QuestionnaireContract : Contract QuestionnaireSysMsg QuestionnaireSysMsg where
  pre := fun m => match m with
    | .req_2_1_1_s1 i => Questionnaire_pre_2_1_1_s1 i
    | .req_2_3_1_1_s1 i => Questionnaire_pre_2_3_1_1_s1 i
    | _ => True
  post := fun m m' => match m with
    | .req_2_1_1_s1 i => ∃ o, m' = .res_2_1_1_s1 o ∧ Questionnaire_post_2_1_1_s1 i o
    | .req_2_3_1_1_s1 i => ∃ o, m' = .res_2_3_1_1_s1 o ∧ Questionnaire_post_2_3_1_1_s1 i o
    | _ => m' = m

theorem trace_pre_Questionnaire_2_1_1_s1 : ∀ i : L0_2_1_1_s1.Input, L0_2_1_1_s1.Spec.pre i → Questionnaire_pre_2_1_1_s1 i := by
  intros
  first
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1]; done)
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1]; omega)
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1]; decide)
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1]; grind)
  | (unfold Questionnaire_pre_2_1_1_s1 Questionnaire_post_2_1_1_s1 at *; simp_all; done)
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1])

theorem trace_post_Questionnaire_2_1_1_s1 : ∀ (i : L0_2_1_1_s1.Input) (o : L0_2_1_1_s1.Output), L0_2_1_1_s1.Spec.pre i → Questionnaire_post_2_1_1_s1 i o → L0_2_1_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1]; done)
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1]; omega)
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1]; decide)
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1]; grind)
  | (unfold Questionnaire_pre_2_1_1_s1 Questionnaire_post_2_1_1_s1 at *; simp_all; done)
  | (simp_all [Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1, L0_2_1_1_s1.Spec, Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1])

theorem trace_pre_Questionnaire_2_3_1_1_s1 : ∀ i : L0_2_3_1_1_s1.Input, L0_2_3_1_1_s1.Spec.pre i → Questionnaire_pre_2_3_1_1_s1 i := by
  intros
  first
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1]; done)
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1]; omega)
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1]; decide)
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1]; grind)
  | (unfold Questionnaire_pre_2_3_1_1_s1 Questionnaire_post_2_3_1_1_s1 at *; simp_all; done)
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1])

theorem trace_post_Questionnaire_2_3_1_1_s1 : ∀ (i : L0_2_3_1_1_s1.Input) (o : L0_2_3_1_1_s1.Output), L0_2_3_1_1_s1.Spec.pre i → Questionnaire_post_2_3_1_1_s1 i o → L0_2_3_1_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1]; done)
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1]; omega)
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1]; decide)
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1]; grind)
  | (unfold Questionnaire_pre_2_3_1_1_s1 Questionnaire_post_2_3_1_1_s1 at *; simp_all; done)
  | (simp_all [Questionnaire_pre_2_3_1_1_s1, Questionnaire_post_2_3_1_1_s1, L0_2_3_1_1_s1.Spec, Questionnaire_pre_2_1_1_s1, Questionnaire_post_2_1_1_s1])

theorem po2_QuestionnaireSys : Contract.Refines (QuestionnaireContract) QuestionnaireSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_2_1_1_s1 i => exact trace_pre_Questionnaire_2_1_1_s1 i h
    | res_2_1_1_s1 o => cases h
    | req_2_3_1_1_s1 i => exact trace_pre_Questionnaire_2_3_1_1_s1 i h
    | res_2_3_1_1_s1 o => cases h
  · intro m z hpre h1
    cases m with
    | req_2_1_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Questionnaire_2_1_1_s1 i o hpre h1⟩
    | res_2_1_1_s1 o => cases hpre
    | req_2_3_1_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Questionnaire_2_3_1_1_s1 i o hpre h1⟩
    | res_2_3_1_1_s1 o => cases hpre

theorem system_sound_QuestionnaireSys {f : QuestionnaireSysMsg → QuestionnaireSysMsg}
    (hf : QuestionnaireContract.Satisfies f) : QuestionnaireSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_QuestionnaireSys hf
