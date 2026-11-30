import ContractForge
open ContractForge

-- L1 architecture of ChangeSys (generated; statements by the harness)

-- locked context sha 2eb1bb441c80; chain: Change

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_0_s5
-- 0/S5
structure Input where
  version : Nat
  changes : List String
  deriving DecidableEq, Repr

structure Output where
  version : Nat
  changes : List String
  deriving DecidableEq, Repr

-- IMPL: Versioning and Change Log

def Spec : Contract Input Output where
  pre  := fun i => i.version > 0
  post := fun i o => o.version = i.version + 1 ∧
                     o.changes = i.changes
end L0_0_s5

namespace L0_4_3_1_i2
-- 4.3.1/I2
structure Input where
  currentState : String
  changesApplied : Nat
  deriving DecidableEq, Repr

structure Output where
  newState : String
  changesApplied : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentState ≠ ""
  post := fun i o => o.newState = i.currentState ++ " (updated)" ∧
                     o.changesApplied = i.changesApplied + 1
end L0_4_3_1_i2

namespace L0_5_1_s6
-- 5.1/S6
structure ValueChange where
  value : Nat
  changeType : String
  deriving DecidableEq, Repr

structure Input where
  vcd : ValueChange
  changeType : String
  deriving DecidableEq, Repr

structure Output where
  vcd : ValueChange
  changeType : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcd.value ≥ 0
  post := fun i o => o.vcd = i.vcd ∧ o.changeType = i.changeType
end L0_5_1_s6

/-- Messages of ChangeSys: a request to and a response from each operation. -/
inductive ChangeSysMsg where
  | req_0_s5 (i : L0_0_s5.Input)
  | res_0_s5 (o : L0_0_s5.Output)
  | req_4_3_1_i2 (i : L0_4_3_1_i2.Input)
  | res_4_3_1_i2 (o : L0_4_3_1_i2.Output)
  | req_5_1_s6 (i : L0_5_1_s6.Input)
  | res_5_1_s6 (o : L0_5_1_s6.Output)

/-- The system spec of ChangeSys: every L0 spec of the group, one case per operation. -/
def ChangeSysSystemSpec : Contract ChangeSysMsg ChangeSysMsg where
  pre := fun m => match m with
    | .req_0_s5 i => L0_0_s5.Spec.pre i
    | .req_4_3_1_i2 i => L0_4_3_1_i2.Spec.pre i
    | .req_5_1_s6 i => L0_5_1_s6.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_0_s5 i => ∃ o, m' = .res_0_s5 o ∧ L0_0_s5.Spec.post i o
    | .req_4_3_1_i2 i => ∃ o, m' = .res_4_3_1_i2 o ∧ L0_4_3_1_i2.Spec.post i o
    | .req_5_1_s6 i => ∃ o, m' = .res_5_1_s6 o ∧ L0_5_1_s6.Spec.post i o
    | _ => False

-- ===== component Change =====

def Change_pre_0_s5 (i : L0_0_s5.Input) : Prop := i.version > 0
def Change_post_0_s5 (i : L0_0_s5.Input) (o : L0_0_s5.Output) : Prop := 
  o.version = i.version + 1 ∧ o.changes = i.changes

def Change_pre_4_3_1_i2 (i : L0_4_3_1_i2.Input) : Prop := i.currentState ≠ ""
def Change_post_4_3_1_i2 (i : L0_4_3_1_i2.Input) (o : L0_4_3_1_i2.Output) : Prop := 
  o.newState = i.currentState ++ " (updated)" ∧ o.changesApplied = i.changesApplied + 1

def Change_pre_5_1_s6 (i : L0_5_1_s6.Input) : Prop := i.vcd.value ≥ 0
def Change_post_5_1_s6 (i : L0_5_1_s6.Input) (o : L0_5_1_s6.Output) : Prop := o.vcd = i.vcd ∧ o.changeType = i.changeType

/-- Component Change: owns 0/S5, 4.3.1/I2, 5.1/S6. -/
def ChangeContract : Contract ChangeSysMsg ChangeSysMsg where
  pre := fun m => match m with
    | .req_0_s5 i => Change_pre_0_s5 i
    | .req_4_3_1_i2 i => Change_pre_4_3_1_i2 i
    | .req_5_1_s6 i => Change_pre_5_1_s6 i
    | _ => True
  post := fun m m' => match m with
    | .req_0_s5 i => ∃ o, m' = .res_0_s5 o ∧ Change_post_0_s5 i o
    | .req_4_3_1_i2 i => ∃ o, m' = .res_4_3_1_i2 o ∧ Change_post_4_3_1_i2 i o
    | .req_5_1_s6 i => ∃ o, m' = .res_5_1_s6 o ∧ Change_post_5_1_s6 i o
    | _ => m' = m

theorem trace_pre_Change_0_s5 : ∀ i : L0_0_s5.Input, L0_0_s5.Spec.pre i → Change_pre_0_s5 i := by
  intros
  first
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6]; done)
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6]; omega)
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6]; decide)
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6]; grind)
  | (unfold Change_pre_0_s5 Change_post_0_s5 at *; simp_all; done)
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6])

theorem trace_post_Change_0_s5 : ∀ (i : L0_0_s5.Input) (o : L0_0_s5.Output), L0_0_s5.Spec.pre i → Change_post_0_s5 i o → L0_0_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6]; done)
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6]; omega)
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6]; decide)
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6]; grind)
  | (unfold Change_pre_0_s5 Change_post_0_s5 at *; simp_all; done)
  | (simp_all [Change_pre_0_s5, Change_post_0_s5, L0_0_s5.Spec, Change_pre_4_3_1_i2, Change_post_4_3_1_i2, Change_pre_5_1_s6, Change_post_5_1_s6])

theorem trace_pre_Change_4_3_1_i2 : ∀ i : L0_4_3_1_i2.Input, L0_4_3_1_i2.Spec.pre i → Change_pre_4_3_1_i2 i := by
  intros
  first
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6]; done)
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6]; omega)
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6]; decide)
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6]; grind)
  | (unfold Change_pre_4_3_1_i2 Change_post_4_3_1_i2 at *; simp_all; done)
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6])

theorem trace_post_Change_4_3_1_i2 : ∀ (i : L0_4_3_1_i2.Input) (o : L0_4_3_1_i2.Output), L0_4_3_1_i2.Spec.pre i → Change_post_4_3_1_i2 i o → L0_4_3_1_i2.Spec.post i o := by
  intros
  first
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6]; done)
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6]; omega)
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6]; decide)
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6]; grind)
  | (unfold Change_pre_4_3_1_i2 Change_post_4_3_1_i2 at *; simp_all; done)
  | (simp_all [Change_pre_4_3_1_i2, Change_post_4_3_1_i2, L0_4_3_1_i2.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_5_1_s6, Change_post_5_1_s6])

theorem trace_pre_Change_5_1_s6 : ∀ i : L0_5_1_s6.Input, L0_5_1_s6.Spec.pre i → Change_pre_5_1_s6 i := by
  intros
  first
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2]; done)
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2]; omega)
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2]; decide)
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2]; grind)
  | (unfold Change_pre_5_1_s6 Change_post_5_1_s6 at *; simp_all; done)
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2])

theorem trace_post_Change_5_1_s6 : ∀ (i : L0_5_1_s6.Input) (o : L0_5_1_s6.Output), L0_5_1_s6.Spec.pre i → Change_post_5_1_s6 i o → L0_5_1_s6.Spec.post i o := by
  intros
  first
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2]; done)
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2]; omega)
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2]; decide)
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2]; grind)
  | (unfold Change_pre_5_1_s6 Change_post_5_1_s6 at *; simp_all; done)
  | (simp_all [Change_pre_5_1_s6, Change_post_5_1_s6, L0_5_1_s6.Spec, Change_pre_0_s5, Change_post_0_s5, Change_pre_4_3_1_i2, Change_post_4_3_1_i2])

theorem po2_ChangeSys : Contract.Refines (ChangeContract) ChangeSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_0_s5 i => exact trace_pre_Change_0_s5 i h
    | res_0_s5 o => cases h
    | req_4_3_1_i2 i => exact trace_pre_Change_4_3_1_i2 i h
    | res_4_3_1_i2 o => cases h
    | req_5_1_s6 i => exact trace_pre_Change_5_1_s6 i h
    | res_5_1_s6 o => cases h
  · intro m z hpre h1
    cases m with
    | req_0_s5 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Change_0_s5 i o hpre h1⟩
    | res_0_s5 o => cases hpre
    | req_4_3_1_i2 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Change_4_3_1_i2 i o hpre h1⟩
    | res_4_3_1_i2 o => cases hpre
    | req_5_1_s6 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Change_5_1_s6 i o hpre h1⟩
    | res_5_1_s6 o => cases hpre

theorem system_sound_ChangeSys {f : ChangeSysMsg → ChangeSysMsg}
    (hf : ChangeContract.Satisfies f) : ChangeSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_ChangeSys hf
