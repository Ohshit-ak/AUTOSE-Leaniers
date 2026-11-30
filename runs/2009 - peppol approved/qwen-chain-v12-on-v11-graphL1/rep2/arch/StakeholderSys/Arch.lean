import ContractForge
open ContractForge

-- L1 architecture of StakeholderSys (generated; statements by the harness)

-- locked context sha d7965acc1f32; chain: Stakeholder

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_4_3_1_s1_2
-- 4.3.1/S1#2
structure Input where
  stakeholders : List String
  deriving DecidableEq, Repr

structure Output where
  stakeholders : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.stakeholders.Nodup ∧
                  i.stakeholders.length = 3 ∧
                  i.stakeholders.contains "Procurement Agency" ∧
                  i.stakeholders.contains "Supplier A" ∧
                  i.stakeholders.contains "Supplier B"
  post := fun i o => o.stakeholders = i.stakeholders
end L0_4_3_1_s1_2

namespace L0_4_4_2_s1
-- 4.4.2/S1
structure Input where
  actions : List String
  stakeholders : List String
  deriving DecidableEq, Repr

structure Output where
  drivingConditions : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.actions.Nodup ∧ i.stakeholders.Nodup
  post := fun i o => 
    (∀ c ∈ o.drivingConditions, ∃ a ∈ i.actions, ∃ s ∈ i.stakeholders, c = a ++ " " ++ s) ∧
    o.drivingConditions.Nodup ∧
    o.drivingConditions.length = i.actions.length * i.stakeholders.length
end L0_4_4_2_s1

/-- Messages of StakeholderSys: a request to and a response from each operation. -/
inductive StakeholderSysMsg where
  | req_4_3_1_s1_2 (i : L0_4_3_1_s1_2.Input)
  | res_4_3_1_s1_2 (o : L0_4_3_1_s1_2.Output)
  | req_4_4_2_s1 (i : L0_4_4_2_s1.Input)
  | res_4_4_2_s1 (o : L0_4_4_2_s1.Output)

/-- The system spec of StakeholderSys: every L0 spec of the group, one case per operation. -/
def StakeholderSysSystemSpec : Contract StakeholderSysMsg StakeholderSysMsg where
  pre := fun m => match m with
    | .req_4_3_1_s1_2 i => L0_4_3_1_s1_2.Spec.pre i
    | .req_4_4_2_s1 i => L0_4_4_2_s1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_4_3_1_s1_2 i => ∃ o, m' = .res_4_3_1_s1_2 o ∧ L0_4_3_1_s1_2.Spec.post i o
    | .req_4_4_2_s1 i => ∃ o, m' = .res_4_4_2_s1 o ∧ L0_4_4_2_s1.Spec.post i o
    | _ => False

-- ===== component Stakeholder =====

def Stakeholder_pre_4_3_1_s1_2 (i : L0_4_3_1_s1_2.Input) : Prop := 
  i.stakeholders.Nodup ∧ 
  i.stakeholders.length = 3 ∧ 
  i.stakeholders.contains "Procurement Agency" ∧ 
  i.stakeholders.contains "Supplier A" ∧ 
  i.stakeholders.contains "Supplier B"

def Stakeholder_post_4_3_1_s1_2 (i : L0_4_3_1_s1_2.Input) (o : L0_4_3_1_s1_2.Output) : Prop := 
  o.stakeholders = i.stakeholders

def Stakeholder_pre_4_4_2_s1 (i : L0_4_4_2_s1.Input) : Prop := i.actions.Nodup ∧ i.stakeholders.Nodup
def Stakeholder_post_4_4_2_s1 (i : L0_4_4_2_s1.Input) (o : L0_4_4_2_s1.Output) : Prop := 
  (∀ c ∈ o.drivingConditions, ∃ a ∈ i.actions, ∃ s ∈ i.stakeholders, c = a ++ " " ++ s) ∧
  o.drivingConditions.Nodup ∧
  o.drivingConditions.length = i.actions.length * i.stakeholders.length

/-- Component Stakeholder: owns 4.3.1/S1#2, 4.4.2/S1. -/
def StakeholderContract : Contract StakeholderSysMsg StakeholderSysMsg where
  pre := fun m => match m with
    | .req_4_3_1_s1_2 i => Stakeholder_pre_4_3_1_s1_2 i
    | .req_4_4_2_s1 i => Stakeholder_pre_4_4_2_s1 i
    | _ => True
  post := fun m m' => match m with
    | .req_4_3_1_s1_2 i => ∃ o, m' = .res_4_3_1_s1_2 o ∧ Stakeholder_post_4_3_1_s1_2 i o
    | .req_4_4_2_s1 i => ∃ o, m' = .res_4_4_2_s1 o ∧ Stakeholder_post_4_4_2_s1 i o
    | _ => m' = m

theorem trace_pre_Stakeholder_4_3_1_s1_2 : ∀ i : L0_4_3_1_s1_2.Input, L0_4_3_1_s1_2.Spec.pre i → Stakeholder_pre_4_3_1_s1_2 i := by
  intros
  first
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1]; done)
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1]; omega)
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1]; decide)
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1]; grind)
  | (unfold Stakeholder_pre_4_3_1_s1_2 Stakeholder_post_4_3_1_s1_2 at *; simp_all; done)
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1])

theorem trace_post_Stakeholder_4_3_1_s1_2 : ∀ (i : L0_4_3_1_s1_2.Input) (o : L0_4_3_1_s1_2.Output), L0_4_3_1_s1_2.Spec.pre i → Stakeholder_post_4_3_1_s1_2 i o → L0_4_3_1_s1_2.Spec.post i o := by
  intros
  first
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1]; done)
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1]; omega)
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1]; decide)
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1]; grind)
  | (unfold Stakeholder_pre_4_3_1_s1_2 Stakeholder_post_4_3_1_s1_2 at *; simp_all; done)
  | (simp_all [Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2, L0_4_3_1_s1_2.Spec, Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1])

theorem trace_pre_Stakeholder_4_4_2_s1 : ∀ i : L0_4_4_2_s1.Input, L0_4_4_2_s1.Spec.pre i → Stakeholder_pre_4_4_2_s1 i := by
  intros
  first
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2]; done)
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2]; omega)
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2]; decide)
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2]; grind)
  | (unfold Stakeholder_pre_4_4_2_s1 Stakeholder_post_4_4_2_s1 at *; simp_all; done)
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2])

theorem trace_post_Stakeholder_4_4_2_s1 : ∀ (i : L0_4_4_2_s1.Input) (o : L0_4_4_2_s1.Output), L0_4_4_2_s1.Spec.pre i → Stakeholder_post_4_4_2_s1 i o → L0_4_4_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2]; done)
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2]; omega)
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2]; decide)
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2]; grind)
  | (unfold Stakeholder_pre_4_4_2_s1 Stakeholder_post_4_4_2_s1 at *; simp_all; done)
  | (simp_all [Stakeholder_pre_4_4_2_s1, Stakeholder_post_4_4_2_s1, L0_4_4_2_s1.Spec, Stakeholder_pre_4_3_1_s1_2, Stakeholder_post_4_3_1_s1_2])

theorem po2_StakeholderSys : Contract.Refines (StakeholderContract) StakeholderSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_4_3_1_s1_2 i => exact trace_pre_Stakeholder_4_3_1_s1_2 i h
    | res_4_3_1_s1_2 o => cases h
    | req_4_4_2_s1 i => exact trace_pre_Stakeholder_4_4_2_s1 i h
    | res_4_4_2_s1 o => cases h
  · intro m z hpre h1
    cases m with
    | req_4_3_1_s1_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Stakeholder_4_3_1_s1_2 i o hpre h1⟩
    | res_4_3_1_s1_2 o => cases hpre
    | req_4_4_2_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Stakeholder_4_4_2_s1 i o hpre h1⟩
    | res_4_4_2_s1 o => cases hpre

theorem system_sound_StakeholderSys {f : StakeholderSysMsg → StakeholderSysMsg}
    (hf : StakeholderContract.Satisfies f) : StakeholderSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_StakeholderSys hf
