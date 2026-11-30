import ContractForge
open ContractForge

-- L1 architecture of UnitDefinitionSys (generated; statements by the harness)

-- locked context sha 5c8acc65d092; chain: UnitDefinition

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_3_1_1_3_3_s2
-- 3.1.1.3.3/S2
structure UnitDefinition where
  maxConcurrentUnits : Nat
  deriving DecidableEq, Repr

structure Input where
  initFile : String
  maxConcurrentUnits : Nat
  deriving DecidableEq, Repr

structure Output where
  maxConcurrentUnits : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.initFile ≠ ""
  post := fun i o => o.maxConcurrentUnits = i.maxConcurrentUnits
end L0_3_1_1_3_3_s2

namespace L0_3_1_7_3_s1
-- 3.1.7.3/S1
structure Input where
  alarmType : String
  deriving DecidableEq, Repr

structure Output where
  selectedAlarm : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.alarmType ∈ ["alarm1", "alarm2"]
  post := fun i o => o.selectedAlarm = i.alarmType ∧
                     (o.selectedAlarm = "alarm1" ↔ i.alarmType = "alarm1") ∧
                     (o.selectedAlarm = "alarm2" ↔ i.alarmType = "alarm2")
end L0_3_1_7_3_s1

/-- Messages of UnitDefinitionSys: a request to and a response from each operation. -/
inductive UnitDefinitionSysMsg where
  | req_3_1_1_3_3_s2 (i : L0_3_1_1_3_3_s2.Input)
  | res_3_1_1_3_3_s2 (o : L0_3_1_1_3_3_s2.Output)
  | req_3_1_7_3_s1 (i : L0_3_1_7_3_s1.Input)
  | res_3_1_7_3_s1 (o : L0_3_1_7_3_s1.Output)

/-- The system spec of UnitDefinitionSys: every L0 spec of the group, one case per operation. -/
def UnitDefinitionSysSystemSpec : Contract UnitDefinitionSysMsg UnitDefinitionSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_3_3_s2 i => L0_3_1_1_3_3_s2.Spec.pre i
    | .req_3_1_7_3_s1 i => L0_3_1_7_3_s1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_3_1_1_3_3_s2 i => ∃ o, m' = .res_3_1_1_3_3_s2 o ∧ L0_3_1_1_3_3_s2.Spec.post i o
    | .req_3_1_7_3_s1 i => ∃ o, m' = .res_3_1_7_3_s1 o ∧ L0_3_1_7_3_s1.Spec.post i o
    | _ => False

-- ===== component UnitDefinition =====

def UnitDefinition_pre_3_1_1_3_3_s2 (i : L0_3_1_1_3_3_s2.Input) : Prop := i.initFile ≠ ""
def UnitDefinition_post_3_1_1_3_3_s2 (i : L0_3_1_1_3_3_s2.Input) (o : L0_3_1_1_3_3_s2.Output) : Prop := o.maxConcurrentUnits = i.maxConcurrentUnits

def UnitDefinition_pre_3_1_7_3_s1 (i : L0_3_1_7_3_s1.Input) : Prop := i.alarmType ∈ ["alarm1", "alarm2"]
def UnitDefinition_post_3_1_7_3_s1 (i : L0_3_1_7_3_s1.Input) (o : L0_3_1_7_3_s1.Output) : Prop := 
  o.selectedAlarm = i.alarmType ∧ 
  (o.selectedAlarm = "alarm1" ↔ i.alarmType = "alarm1") ∧ 
  (o.selectedAlarm = "alarm2" ↔ i.alarmType = "alarm2")

/-- Component UnitDefinition: owns 3.1.1.3.3/S2, 3.1.7.3/S1. -/
def UnitDefinitionContract : Contract UnitDefinitionSysMsg UnitDefinitionSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_3_3_s2 i => UnitDefinition_pre_3_1_1_3_3_s2 i
    | .req_3_1_7_3_s1 i => UnitDefinition_pre_3_1_7_3_s1 i
    | _ => True
  post := fun m m' => match m with
    | .req_3_1_1_3_3_s2 i => ∃ o, m' = .res_3_1_1_3_3_s2 o ∧ UnitDefinition_post_3_1_1_3_3_s2 i o
    | .req_3_1_7_3_s1 i => ∃ o, m' = .res_3_1_7_3_s1 o ∧ UnitDefinition_post_3_1_7_3_s1 i o
    | _ => m' = m

theorem trace_pre_UnitDefinition_3_1_1_3_3_s2 : ∀ i : L0_3_1_1_3_3_s2.Input, L0_3_1_1_3_3_s2.Spec.pre i → UnitDefinition_pre_3_1_1_3_3_s2 i := by
  intros
  first
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1]; done)
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1]; omega)
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1]; decide)
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1]; grind)
  | (unfold UnitDefinition_pre_3_1_1_3_3_s2 UnitDefinition_post_3_1_1_3_3_s2 at *; simp_all; done)
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1])

theorem trace_post_UnitDefinition_3_1_1_3_3_s2 : ∀ (i : L0_3_1_1_3_3_s2.Input) (o : L0_3_1_1_3_3_s2.Output), L0_3_1_1_3_3_s2.Spec.pre i → UnitDefinition_post_3_1_1_3_3_s2 i o → L0_3_1_1_3_3_s2.Spec.post i o := by
  intros
  first
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1]; done)
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1]; omega)
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1]; decide)
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1]; grind)
  | (unfold UnitDefinition_pre_3_1_1_3_3_s2 UnitDefinition_post_3_1_1_3_3_s2 at *; simp_all; done)
  | (simp_all [UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2, L0_3_1_1_3_3_s2.Spec, UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1])

theorem trace_pre_UnitDefinition_3_1_7_3_s1 : ∀ i : L0_3_1_7_3_s1.Input, L0_3_1_7_3_s1.Spec.pre i → UnitDefinition_pre_3_1_7_3_s1 i := by
  intros
  first
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2]; done)
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2]; omega)
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2]; decide)
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2]; grind)
  | (unfold UnitDefinition_pre_3_1_7_3_s1 UnitDefinition_post_3_1_7_3_s1 at *; simp_all; done)
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2])

theorem trace_post_UnitDefinition_3_1_7_3_s1 : ∀ (i : L0_3_1_7_3_s1.Input) (o : L0_3_1_7_3_s1.Output), L0_3_1_7_3_s1.Spec.pre i → UnitDefinition_post_3_1_7_3_s1 i o → L0_3_1_7_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2]; done)
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2]; omega)
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2]; decide)
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2]; grind)
  | (unfold UnitDefinition_pre_3_1_7_3_s1 UnitDefinition_post_3_1_7_3_s1 at *; simp_all; done)
  | (simp_all [UnitDefinition_pre_3_1_7_3_s1, UnitDefinition_post_3_1_7_3_s1, L0_3_1_7_3_s1.Spec, UnitDefinition_pre_3_1_1_3_3_s2, UnitDefinition_post_3_1_1_3_3_s2])

theorem po2_UnitDefinitionSys : Contract.Refines (UnitDefinitionContract) UnitDefinitionSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_3_1_1_3_3_s2 i => exact trace_pre_UnitDefinition_3_1_1_3_3_s2 i h
    | res_3_1_1_3_3_s2 o => cases h
    | req_3_1_7_3_s1 i => exact trace_pre_UnitDefinition_3_1_7_3_s1 i h
    | res_3_1_7_3_s1 o => cases h
  · intro m z hpre h1
    cases m with
    | req_3_1_1_3_3_s2 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_UnitDefinition_3_1_1_3_3_s2 i o hpre h1⟩
    | res_3_1_1_3_3_s2 o => cases hpre
    | req_3_1_7_3_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_UnitDefinition_3_1_7_3_s1 i o hpre h1⟩
    | res_3_1_7_3_s1 o => cases hpre

theorem system_sound_UnitDefinitionSys {f : UnitDefinitionSysMsg → UnitDefinitionSysMsg}
    (hf : UnitDefinitionContract.Satisfies f) : UnitDefinitionSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_UnitDefinitionSys hf
