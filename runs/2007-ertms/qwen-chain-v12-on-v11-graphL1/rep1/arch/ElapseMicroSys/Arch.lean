import ContractForge
open ContractForge

-- L1 architecture of ElapseMicroSys (generated; statements by the harness)

-- locked context sha 862d132eff51; chain: ElapseMicro

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_4_1_4_2a
-- 4.1.4.2a
structure Input where
  acknowledged : Bool
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  acknowledged : Bool
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.acknowledged
  post := fun i o => o.acknowledged = i.acknowledged ∧
                     o.elapsedMicros ≤ 5000000
end L0_4_1_4_2a

namespace L0_4_3_10_5
-- 4.3.10.5
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≥ 86400000000
end L0_4_3_10_5

namespace L0_4_3_7_2
-- 4.3.7.2
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≥ 5000000
end L0_4_3_7_2

/-- Messages of ElapseMicroSys: a request to and a response from each operation. -/
inductive ElapseMicroSysMsg where
  | req_4_1_4_2a (i : L0_4_1_4_2a.Input)
  | res_4_1_4_2a (o : L0_4_1_4_2a.Output)
  | req_4_3_10_5 (i : L0_4_3_10_5.Input)
  | res_4_3_10_5 (o : L0_4_3_10_5.Output)
  | req_4_3_7_2 (i : L0_4_3_7_2.Input)
  | res_4_3_7_2 (o : L0_4_3_7_2.Output)

/-- The system spec of ElapseMicroSys: every L0 spec of the group, one case per operation. -/
def ElapseMicroSysSystemSpec : Contract ElapseMicroSysMsg ElapseMicroSysMsg where
  pre := fun m => match m with
    | .req_4_1_4_2a i => L0_4_1_4_2a.Spec.pre i
    | .req_4_3_10_5 i => L0_4_3_10_5.Spec.pre i
    | .req_4_3_7_2 i => L0_4_3_7_2.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_4_1_4_2a i => ∃ o, m' = .res_4_1_4_2a o ∧ L0_4_1_4_2a.Spec.post i o
    | .req_4_3_10_5 i => ∃ o, m' = .res_4_3_10_5 o ∧ L0_4_3_10_5.Spec.post i o
    | .req_4_3_7_2 i => ∃ o, m' = .res_4_3_7_2 o ∧ L0_4_3_7_2.Spec.post i o
    | _ => False

-- ===== component ElapseMicro =====

def ElapseMicro_pre_4_1_4_2a (i : L0_4_1_4_2a.Input) : Prop := i.acknowledged
def ElapseMicro_post_4_1_4_2a (i : L0_4_1_4_2a.Input) (o : L0_4_1_4_2a.Output) : Prop := 
  o.acknowledged = i.acknowledged ∧ o.elapsedMicros ≤ 5000000

def ElapseMicro_pre_4_3_10_5 (i : L0_4_3_10_5.Input) : Prop := True
def ElapseMicro_post_4_3_10_5 (i : L0_4_3_10_5.Input) (o : L0_4_3_10_5.Output) : Prop := o.elapsedMicros ≥ 86400000000

def ElapseMicro_pre_4_3_7_2 (i : L0_4_3_7_2.Input) : Prop := True
def ElapseMicro_post_4_3_7_2 (i : L0_4_3_7_2.Input) (o : L0_4_3_7_2.Output) : Prop := o.elapsedMicros ≥ 5000000

/-- Component ElapseMicro: owns 4.1.4.2a, 4.3.10.5, 4.3.7.2. -/
def ElapseMicroContract : Contract ElapseMicroSysMsg ElapseMicroSysMsg where
  pre := fun m => match m with
    | .req_4_1_4_2a i => ElapseMicro_pre_4_1_4_2a i
    | .req_4_3_10_5 i => ElapseMicro_pre_4_3_10_5 i
    | .req_4_3_7_2 i => ElapseMicro_pre_4_3_7_2 i
    | _ => True
  post := fun m m' => match m with
    | .req_4_1_4_2a i => ∃ o, m' = .res_4_1_4_2a o ∧ ElapseMicro_post_4_1_4_2a i o
    | .req_4_3_10_5 i => ∃ o, m' = .res_4_3_10_5 o ∧ ElapseMicro_post_4_3_10_5 i o
    | .req_4_3_7_2 i => ∃ o, m' = .res_4_3_7_2 o ∧ ElapseMicro_post_4_3_7_2 i o
    | _ => m' = m

theorem trace_pre_ElapseMicro_4_1_4_2a : ∀ i : L0_4_1_4_2a.Input, L0_4_1_4_2a.Spec.pre i → ElapseMicro_pre_4_1_4_2a i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; done)
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; omega)
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; decide)
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; grind)
  | (unfold ElapseMicro_pre_4_1_4_2a ElapseMicro_post_4_1_4_2a at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2])

theorem trace_post_ElapseMicro_4_1_4_2a : ∀ (i : L0_4_1_4_2a.Input) (o : L0_4_1_4_2a.Output), L0_4_1_4_2a.Spec.pre i → ElapseMicro_post_4_1_4_2a i o → L0_4_1_4_2a.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; done)
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; omega)
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; decide)
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; grind)
  | (unfold ElapseMicro_pre_4_1_4_2a ElapseMicro_post_4_1_4_2a at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, L0_4_1_4_2a.Spec, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2])

theorem trace_pre_ElapseMicro_4_3_10_5 : ∀ i : L0_4_3_10_5.Input, L0_4_3_10_5.Spec.pre i → ElapseMicro_pre_4_3_10_5 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; done)
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; omega)
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; decide)
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; grind)
  | (unfold ElapseMicro_pre_4_3_10_5 ElapseMicro_post_4_3_10_5 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2])

theorem trace_post_ElapseMicro_4_3_10_5 : ∀ (i : L0_4_3_10_5.Input) (o : L0_4_3_10_5.Output), L0_4_3_10_5.Spec.pre i → ElapseMicro_post_4_3_10_5 i o → L0_4_3_10_5.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; done)
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; omega)
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; decide)
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2]; grind)
  | (unfold ElapseMicro_pre_4_3_10_5 ElapseMicro_post_4_3_10_5 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5, L0_4_3_10_5.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2])

theorem trace_pre_ElapseMicro_4_3_7_2 : ∀ i : L0_4_3_7_2.Input, L0_4_3_7_2.Spec.pre i → ElapseMicro_pre_4_3_7_2 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5]; done)
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5]; omega)
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5]; decide)
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5]; grind)
  | (unfold ElapseMicro_pre_4_3_7_2 ElapseMicro_post_4_3_7_2 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5])

theorem trace_post_ElapseMicro_4_3_7_2 : ∀ (i : L0_4_3_7_2.Input) (o : L0_4_3_7_2.Output), L0_4_3_7_2.Spec.pre i → ElapseMicro_post_4_3_7_2 i o → L0_4_3_7_2.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5]; done)
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5]; omega)
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5]; decide)
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5]; grind)
  | (unfold ElapseMicro_pre_4_3_7_2 ElapseMicro_post_4_3_7_2 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_4_3_7_2, ElapseMicro_post_4_3_7_2, L0_4_3_7_2.Spec, ElapseMicro_pre_4_1_4_2a, ElapseMicro_post_4_1_4_2a, ElapseMicro_pre_4_3_10_5, ElapseMicro_post_4_3_10_5])

theorem po2_ElapseMicroSys : Contract.Refines (ElapseMicroContract) ElapseMicroSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_4_1_4_2a i => exact trace_pre_ElapseMicro_4_1_4_2a i h
    | res_4_1_4_2a o => cases h
    | req_4_3_10_5 i => exact trace_pre_ElapseMicro_4_3_10_5 i h
    | res_4_3_10_5 o => cases h
    | req_4_3_7_2 i => exact trace_pre_ElapseMicro_4_3_7_2 i h
    | res_4_3_7_2 o => cases h
  · intro m z hpre h1
    cases m with
    | req_4_1_4_2a i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_4_1_4_2a i o hpre h1⟩
    | res_4_1_4_2a o => cases hpre
    | req_4_3_10_5 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_4_3_10_5 i o hpre h1⟩
    | res_4_3_10_5 o => cases hpre
    | req_4_3_7_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_4_3_7_2 i o hpre h1⟩
    | res_4_3_7_2 o => cases hpre

theorem system_sound_ElapseMicroSys {f : ElapseMicroSysMsg → ElapseMicroSysMsg}
    (hf : ElapseMicroContract.Satisfies f) : ElapseMicroSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_ElapseMicroSys hf
