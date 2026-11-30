import ContractForge
open ContractForge

-- L1 architecture of RuleChangeSys (generated; statements by the harness)

-- locked context sha a005b5dac56b; chain: RuleChange

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_4_3_1_s11
-- 4.3.1/S11
structure RuleSetChange where
  newRules : List String
  deriving DecidableEq, Repr

structure OrchestrationLogic where
  logic : List String
  deriving DecidableEq, Repr

structure Input where
  currentRules : List String
  newRules     : List String
  deriving DecidableEq, Repr

structure Output where
  updatedLogic : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentRules.Nodup
  post := fun i o => o.updatedLogic = i.currentRules ++ i.newRules
end L0_4_3_1_s11

namespace L0_4_3_1_s8
-- 4.3.1/S8
structure Input where
  legalRules : List String
  deriving DecidableEq, Repr

structure Output where
  legalRules : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.legalRules.Nodup
  post := fun i o => o.legalRules.Nodup ∧
                     (o.legalRules.length = i.legalRules.length) ∧
                     (∃ r ∈ o.legalRules, r ∈ i.legalRules) ∧
                     (∀ r ∈ i.legalRules, r ∈ o.legalRules ∨
                      (∃ r' ∈ o.legalRules, r' ≠ r ∧ r' ≠ r ∧
                       r'.splitOn " " = r.splitOn " "))
end L0_4_3_1_s8

/-- Messages of RuleChangeSys: a request to and a response from each operation. -/
inductive RuleChangeSysMsg where
  | req_4_3_1_s11 (i : L0_4_3_1_s11.Input)
  | res_4_3_1_s11 (o : L0_4_3_1_s11.Output)
  | req_4_3_1_s8 (i : L0_4_3_1_s8.Input)
  | res_4_3_1_s8 (o : L0_4_3_1_s8.Output)

/-- The system spec of RuleChangeSys: every L0 spec of the group, one case per operation. -/
def RuleChangeSysSystemSpec : Contract RuleChangeSysMsg RuleChangeSysMsg where
  pre := fun m => match m with
    | .req_4_3_1_s11 i => L0_4_3_1_s11.Spec.pre i
    | .req_4_3_1_s8 i => L0_4_3_1_s8.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_4_3_1_s11 i => ∃ o, m' = .res_4_3_1_s11 o ∧ L0_4_3_1_s11.Spec.post i o
    | .req_4_3_1_s8 i => ∃ o, m' = .res_4_3_1_s8 o ∧ L0_4_3_1_s8.Spec.post i o
    | _ => False

-- ===== component RuleChange =====

def RuleChange_pre_4_3_1_s11 (i : L0_4_3_1_s11.Input) : Prop := i.currentRules.Nodup
def RuleChange_post_4_3_1_s11 (i : L0_4_3_1_s11.Input) (o : L0_4_3_1_s11.Output) : Prop := o.updatedLogic = i.currentRules ++ i.newRules

def RuleChange_pre_4_3_1_s8 (i : L0_4_3_1_s8.Input) : Prop := i.legalRules.Nodup
def RuleChange_post_4_3_1_s8 (i : L0_4_3_1_s8.Input) (o : L0_4_3_1_s8.Output) : Prop := 
  o.legalRules.Nodup ∧
  (o.legalRules.length = i.legalRules.length) ∧
  (∃ r ∈ o.legalRules, r ∈ i.legalRules) ∧
  (∀ r ∈ i.legalRules, r ∈ o.legalRules ∨
   (∃ r' ∈ o.legalRules, r' ≠ r ∧ r' ≠ r ∧
    r'.splitOn " " = r.splitOn " "))

/-- Component RuleChange: owns 4.3.1/S11, 4.3.1/S8. -/
def RuleChangeContract : Contract RuleChangeSysMsg RuleChangeSysMsg where
  pre := fun m => match m with
    | .req_4_3_1_s11 i => RuleChange_pre_4_3_1_s11 i
    | .req_4_3_1_s8 i => RuleChange_pre_4_3_1_s8 i
    | _ => True
  post := fun m m' => match m with
    | .req_4_3_1_s11 i => ∃ o, m' = .res_4_3_1_s11 o ∧ RuleChange_post_4_3_1_s11 i o
    | .req_4_3_1_s8 i => ∃ o, m' = .res_4_3_1_s8 o ∧ RuleChange_post_4_3_1_s8 i o
    | _ => m' = m

theorem trace_pre_RuleChange_4_3_1_s11 : ∀ i : L0_4_3_1_s11.Input, L0_4_3_1_s11.Spec.pre i → RuleChange_pre_4_3_1_s11 i := by
  intros
  first
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8]; done)
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8]; omega)
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8]; decide)
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8]; grind)
  | (unfold RuleChange_pre_4_3_1_s11 RuleChange_post_4_3_1_s11 at *; simp_all; done)
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8])

theorem trace_post_RuleChange_4_3_1_s11 : ∀ (i : L0_4_3_1_s11.Input) (o : L0_4_3_1_s11.Output), L0_4_3_1_s11.Spec.pre i → RuleChange_post_4_3_1_s11 i o → L0_4_3_1_s11.Spec.post i o := by
  intros
  first
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8]; done)
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8]; omega)
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8]; decide)
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8]; grind)
  | (unfold RuleChange_pre_4_3_1_s11 RuleChange_post_4_3_1_s11 at *; simp_all; done)
  | (simp_all [RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11, L0_4_3_1_s11.Spec, RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8])

theorem trace_pre_RuleChange_4_3_1_s8 : ∀ i : L0_4_3_1_s8.Input, L0_4_3_1_s8.Spec.pre i → RuleChange_pre_4_3_1_s8 i := by
  intros
  first
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11]; done)
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11]; omega)
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11]; decide)
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11]; grind)
  | (unfold RuleChange_pre_4_3_1_s8 RuleChange_post_4_3_1_s8 at *; simp_all; done)
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11])

theorem trace_post_RuleChange_4_3_1_s8 : ∀ (i : L0_4_3_1_s8.Input) (o : L0_4_3_1_s8.Output), L0_4_3_1_s8.Spec.pre i → RuleChange_post_4_3_1_s8 i o → L0_4_3_1_s8.Spec.post i o := by
  intros
  first
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11]; done)
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11]; omega)
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11]; decide)
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11]; grind)
  | (unfold RuleChange_pre_4_3_1_s8 RuleChange_post_4_3_1_s8 at *; simp_all; done)
  | (simp_all [RuleChange_pre_4_3_1_s8, RuleChange_post_4_3_1_s8, L0_4_3_1_s8.Spec, RuleChange_pre_4_3_1_s11, RuleChange_post_4_3_1_s11])

theorem po2_RuleChangeSys : Contract.Refines (RuleChangeContract) RuleChangeSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_4_3_1_s11 i => exact trace_pre_RuleChange_4_3_1_s11 i h
    | res_4_3_1_s11 o => cases h
    | req_4_3_1_s8 i => exact trace_pre_RuleChange_4_3_1_s8 i h
    | res_4_3_1_s8 o => cases h
  · intro m z hpre h1
    cases m with
    | req_4_3_1_s11 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_RuleChange_4_3_1_s11 i o hpre h1⟩
    | res_4_3_1_s11 o => cases hpre
    | req_4_3_1_s8 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_RuleChange_4_3_1_s8 i o hpre h1⟩
    | res_4_3_1_s8 o => cases hpre

theorem system_sound_RuleChangeSys {f : RuleChangeSysMsg → RuleChangeSysMsg}
    (hf : RuleChangeContract.Satisfies f) : RuleChangeSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_RuleChangeSys hf
