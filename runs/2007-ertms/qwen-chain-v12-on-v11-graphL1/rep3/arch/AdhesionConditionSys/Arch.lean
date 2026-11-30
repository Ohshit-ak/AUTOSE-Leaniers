import ContractForge
open ContractForge

-- L1 architecture of AdhesionConditionSys (generated; statements by the harness)

-- locked context sha 644c4be44dbc; chain: AdhesionCondition

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_4_1_1_3a_2
-- 4.1.1.3a#2
structure AdhesionCondition where
  frictionCoefficient : Nat
  temperature         : Nat
  deriving DecidableEq, Repr

structure Input where
  conditions : List AdhesionCondition
  deriving DecidableEq, Repr

structure Output where
  conditions : List AdhesionCondition
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.conditions.length = i.conditions.length ∧
                     ∀ j ∈ o.conditions, ∃ k ∈ i.conditions, j.frictionCoefficient = k.frictionCoefficient ∧
                     j.temperature = k.temperature
end L0_4_1_1_3a_2

namespace L0_4_1_1_3b
-- 4.1.1.3b
structure Input where
  adhesionConditions : String
  tracksideInfo      : String
  deriving DecidableEq, Repr

structure Output where
  adhesionConditions : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.adhesionConditions ≠ "" ∧ i.tracksideInfo ≠ ""
  post := fun i o => o.adhesionConditions = if i.tracksideInfo = i.adhesionConditions then i.adhesionConditions
                                                  else i.tracksideInfo
end L0_4_1_1_3b

/-- Messages of AdhesionConditionSys: a request to and a response from each operation. -/
inductive AdhesionConditionSysMsg where
  | req_4_1_1_3a_2 (i : L0_4_1_1_3a_2.Input)
  | res_4_1_1_3a_2 (o : L0_4_1_1_3a_2.Output)
  | req_4_1_1_3b (i : L0_4_1_1_3b.Input)
  | res_4_1_1_3b (o : L0_4_1_1_3b.Output)

/-- The system spec of AdhesionConditionSys: every L0 spec of the group, one case per operation. -/
def AdhesionConditionSysSystemSpec : Contract AdhesionConditionSysMsg AdhesionConditionSysMsg where
  pre := fun m => match m with
    | .req_4_1_1_3a_2 i => L0_4_1_1_3a_2.Spec.pre i
    | .req_4_1_1_3b i => L0_4_1_1_3b.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_4_1_1_3a_2 i => ∃ o, m' = .res_4_1_1_3a_2 o ∧ L0_4_1_1_3a_2.Spec.post i o
    | .req_4_1_1_3b i => ∃ o, m' = .res_4_1_1_3b o ∧ L0_4_1_1_3b.Spec.post i o
    | _ => False

-- ===== component AdhesionCondition =====

def AdhesionCondition_pre_4_1_1_3a_2 (i : L0_4_1_1_3a_2.Input) : Prop := True
def AdhesionCondition_post_4_1_1_3a_2 (i : L0_4_1_1_3a_2.Input) (o : L0_4_1_1_3a_2.Output) : Prop :=
  o.conditions.length = i.conditions.length ∧
  ∀ j ∈ o.conditions, ∃ k ∈ i.conditions, j.frictionCoefficient = k.frictionCoefficient ∧
  j.temperature = k.temperature

def AdhesionCondition_pre_4_1_1_3b (i : L0_4_1_1_3b.Input) : Prop := i.adhesionConditions ≠ "" ∧ i.tracksideInfo ≠ ""
def AdhesionCondition_post_4_1_1_3b (i : L0_4_1_1_3b.Input) (o : L0_4_1_1_3b.Output) : Prop := 
  o.adhesionConditions = if i.tracksideInfo = i.adhesionConditions then i.adhesionConditions else i.tracksideInfo

/-- Component AdhesionCondition: owns 4.1.1.3a#2, 4.1.1.3b. -/
def AdhesionConditionContract : Contract AdhesionConditionSysMsg AdhesionConditionSysMsg where
  pre := fun m => match m with
    | .req_4_1_1_3a_2 i => AdhesionCondition_pre_4_1_1_3a_2 i
    | .req_4_1_1_3b i => AdhesionCondition_pre_4_1_1_3b i
    | _ => True
  post := fun m m' => match m with
    | .req_4_1_1_3a_2 i => ∃ o, m' = .res_4_1_1_3a_2 o ∧ AdhesionCondition_post_4_1_1_3a_2 i o
    | .req_4_1_1_3b i => ∃ o, m' = .res_4_1_1_3b o ∧ AdhesionCondition_post_4_1_1_3b i o
    | _ => m' = m

theorem trace_pre_AdhesionCondition_4_1_1_3a_2 : ∀ i : L0_4_1_1_3a_2.Input, L0_4_1_1_3a_2.Spec.pre i → AdhesionCondition_pre_4_1_1_3a_2 i := by
  intros
  first
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b]; done)
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b]; omega)
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b]; decide)
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b]; grind)
  | (unfold AdhesionCondition_pre_4_1_1_3a_2 AdhesionCondition_post_4_1_1_3a_2 at *; simp_all; done)
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b])

theorem trace_post_AdhesionCondition_4_1_1_3a_2 : ∀ (i : L0_4_1_1_3a_2.Input) (o : L0_4_1_1_3a_2.Output), L0_4_1_1_3a_2.Spec.pre i → AdhesionCondition_post_4_1_1_3a_2 i o → L0_4_1_1_3a_2.Spec.post i o := by
  intros
  first
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b]; done)
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b]; omega)
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b]; decide)
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b]; grind)
  | (unfold AdhesionCondition_pre_4_1_1_3a_2 AdhesionCondition_post_4_1_1_3a_2 at *; simp_all; done)
  | (simp_all [AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2, L0_4_1_1_3a_2.Spec, AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b])

theorem trace_pre_AdhesionCondition_4_1_1_3b : ∀ i : L0_4_1_1_3b.Input, L0_4_1_1_3b.Spec.pre i → AdhesionCondition_pre_4_1_1_3b i := by
  intros
  first
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2]; done)
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2]; omega)
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2]; decide)
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2]; grind)
  | (unfold AdhesionCondition_pre_4_1_1_3b AdhesionCondition_post_4_1_1_3b at *; simp_all; done)
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2])

theorem trace_post_AdhesionCondition_4_1_1_3b : ∀ (i : L0_4_1_1_3b.Input) (o : L0_4_1_1_3b.Output), L0_4_1_1_3b.Spec.pre i → AdhesionCondition_post_4_1_1_3b i o → L0_4_1_1_3b.Spec.post i o := by
  intros
  first
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2]; done)
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2]; omega)
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2]; decide)
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2]; grind)
  | (unfold AdhesionCondition_pre_4_1_1_3b AdhesionCondition_post_4_1_1_3b at *; simp_all; done)
  | (simp_all [AdhesionCondition_pre_4_1_1_3b, AdhesionCondition_post_4_1_1_3b, L0_4_1_1_3b.Spec, AdhesionCondition_pre_4_1_1_3a_2, AdhesionCondition_post_4_1_1_3a_2])

theorem po2_AdhesionConditionSys : Contract.Refines (AdhesionConditionContract) AdhesionConditionSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_4_1_1_3a_2 i => exact trace_pre_AdhesionCondition_4_1_1_3a_2 i h
    | res_4_1_1_3a_2 o => cases h
    | req_4_1_1_3b i => exact trace_pre_AdhesionCondition_4_1_1_3b i h
    | res_4_1_1_3b o => cases h
  · intro m z hpre h1
    cases m with
    | req_4_1_1_3a_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_AdhesionCondition_4_1_1_3a_2 i o hpre h1⟩
    | res_4_1_1_3a_2 o => cases hpre
    | req_4_1_1_3b i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_AdhesionCondition_4_1_1_3b i o hpre h1⟩
    | res_4_1_1_3b o => cases hpre

theorem system_sound_AdhesionConditionSys {f : AdhesionConditionSysMsg → AdhesionConditionSysMsg}
    (hf : AdhesionConditionContract.Satisfies f) : AdhesionConditionSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_AdhesionConditionSys hf
