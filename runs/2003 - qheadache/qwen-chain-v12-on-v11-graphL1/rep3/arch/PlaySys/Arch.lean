import ContractForge
open ContractForge

-- L1 architecture of PlaySys (generated; statements by the harness)

-- locked context sha da8c094eb293; chain: Play

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_2_2_3_s1
-- 2.2.3/S1
structure Input where
  actionCount : Nat
  deriving DecidableEq, Repr

structure Output where
  actionCount : Nat
  displaying   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.actionCount = i.actionCount ∧
                     (o.displaying = true ↔ i.actionCount > 0)
end L0_2_2_3_s1

namespace L0_2_2_4_s1
-- 2.2.4/S1
structure Play where
  name  : String
  time  : Nat
  counts: Nat
  deriving DecidableEq, Repr

structure Input where
  user  : String
  play  : Play
  deriving DecidableEq, Repr

structure Output where
  user  : String
  play  : Play
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ ""
  post := fun i o => o.user = i.user ∧
                     (o.play.name = i.play.name ↔ true) ∧
                     (o.play.time = i.play.time ↔ true) ∧
                     (o.play.counts = i.play.counts ↔ true)
end L0_2_2_4_s1

namespace L0_3_2_2_2_1_s2
-- 3.2.2.2.1/S2
structure Input where
  name : String
  deriving DecidableEq, Repr

structure Output where
  name : String
  statistics : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name.length ≤ 20
  post := fun i o => o.name = i.name ∧
                     (o.statistics = "Game finished. Your name: " ++ i.name)
end L0_3_2_2_2_1_s2

/-- Messages of PlaySys: a request to and a response from each operation. -/
inductive PlaySysMsg where
  | req_2_2_3_s1 (i : L0_2_2_3_s1.Input)
  | res_2_2_3_s1 (o : L0_2_2_3_s1.Output)
  | req_2_2_4_s1 (i : L0_2_2_4_s1.Input)
  | res_2_2_4_s1 (o : L0_2_2_4_s1.Output)
  | req_3_2_2_2_1_s2 (i : L0_3_2_2_2_1_s2.Input)
  | res_3_2_2_2_1_s2 (o : L0_3_2_2_2_1_s2.Output)

/-- The system spec of PlaySys: every L0 spec of the group, one case per operation. -/
def PlaySysSystemSpec : Contract PlaySysMsg PlaySysMsg where
  pre := fun m => match m with
    | .req_2_2_3_s1 i => L0_2_2_3_s1.Spec.pre i
    | .req_2_2_4_s1 i => L0_2_2_4_s1.Spec.pre i
    | .req_3_2_2_2_1_s2 i => L0_3_2_2_2_1_s2.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_2_2_3_s1 i => ∃ o, m' = .res_2_2_3_s1 o ∧ L0_2_2_3_s1.Spec.post i o
    | .req_2_2_4_s1 i => ∃ o, m' = .res_2_2_4_s1 o ∧ L0_2_2_4_s1.Spec.post i o
    | .req_3_2_2_2_1_s2 i => ∃ o, m' = .res_3_2_2_2_1_s2 o ∧ L0_3_2_2_2_1_s2.Spec.post i o
    | _ => False

-- ===== component Play =====

def Play_pre_2_2_3_s1 (i : L0_2_2_3_s1.Input) : Prop := true
def Play_post_2_2_3_s1 (i : L0_2_2_3_s1.Input) (o : L0_2_2_3_s1.Output) : Prop := 
  o.actionCount = i.actionCount ∧ (o.displaying = true ↔ i.actionCount > 0)

def Play_pre_2_2_4_s1 (i : L0_2_2_4_s1.Input) : Prop := i.user ≠ ""
def Play_post_2_2_4_s1 (i : L0_2_2_4_s1.Input) (o : L0_2_2_4_s1.Output) : Prop := 
  o.user = i.user ∧
  (o.play.name = i.play.name ↔ true) ∧
  (o.play.time = i.play.time ↔ true) ∧
  (o.play.counts = i.play.counts ↔ true)

def Play_pre_3_2_2_2_1_s2 (i : L0_3_2_2_2_1_s2.Input) : Prop := i.name.length ≤ 20
def Play_post_3_2_2_2_1_s2 (i : L0_3_2_2_2_1_s2.Input) (o : L0_3_2_2_2_1_s2.Output) : Prop := 
  o.name = i.name ∧ o.statistics = "Game finished. Your name: " ++ i.name

/-- Component Play: owns 2.2.3/S1, 2.2.4/S1, 3.2.2.2.1/S2. -/
def PlayContract : Contract PlaySysMsg PlaySysMsg where
  pre := fun m => match m with
    | .req_2_2_3_s1 i => Play_pre_2_2_3_s1 i
    | .req_2_2_4_s1 i => Play_pre_2_2_4_s1 i
    | .req_3_2_2_2_1_s2 i => Play_pre_3_2_2_2_1_s2 i
    | _ => True
  post := fun m m' => match m with
    | .req_2_2_3_s1 i => ∃ o, m' = .res_2_2_3_s1 o ∧ Play_post_2_2_3_s1 i o
    | .req_2_2_4_s1 i => ∃ o, m' = .res_2_2_4_s1 o ∧ Play_post_2_2_4_s1 i o
    | .req_3_2_2_2_1_s2 i => ∃ o, m' = .res_3_2_2_2_1_s2 o ∧ Play_post_3_2_2_2_1_s2 i o
    | _ => m' = m

theorem trace_pre_Play_2_2_3_s1 : ∀ i : L0_2_2_3_s1.Input, L0_2_2_3_s1.Spec.pre i → Play_pre_2_2_3_s1 i := by
  intros
  first
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; done)
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; omega)
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; decide)
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; grind)
  | (unfold Play_pre_2_2_3_s1 Play_post_2_2_3_s1 at *; simp_all; done)
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2])

theorem trace_post_Play_2_2_3_s1 : ∀ (i : L0_2_2_3_s1.Input) (o : L0_2_2_3_s1.Output), L0_2_2_3_s1.Spec.pre i → Play_post_2_2_3_s1 i o → L0_2_2_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; done)
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; omega)
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; decide)
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; grind)
  | (unfold Play_pre_2_2_3_s1 Play_post_2_2_3_s1 at *; simp_all; done)
  | (simp_all [Play_pre_2_2_3_s1, Play_post_2_2_3_s1, L0_2_2_3_s1.Spec, Play_pre_2_2_4_s1, Play_post_2_2_4_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2])

theorem trace_pre_Play_2_2_4_s1 : ∀ i : L0_2_2_4_s1.Input, L0_2_2_4_s1.Spec.pre i → Play_pre_2_2_4_s1 i := by
  intros
  first
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; done)
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; omega)
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; decide)
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; grind)
  | (unfold Play_pre_2_2_4_s1 Play_post_2_2_4_s1 at *; simp_all; done)
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2])

theorem trace_post_Play_2_2_4_s1 : ∀ (i : L0_2_2_4_s1.Input) (o : L0_2_2_4_s1.Output), L0_2_2_4_s1.Spec.pre i → Play_post_2_2_4_s1 i o → L0_2_2_4_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; done)
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; omega)
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; decide)
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2]; grind)
  | (unfold Play_pre_2_2_4_s1 Play_post_2_2_4_s1 at *; simp_all; done)
  | (simp_all [Play_pre_2_2_4_s1, Play_post_2_2_4_s1, L0_2_2_4_s1.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2])

theorem trace_pre_Play_3_2_2_2_1_s2 : ∀ i : L0_3_2_2_2_1_s2.Input, L0_3_2_2_2_1_s2.Spec.pre i → Play_pre_3_2_2_2_1_s2 i := by
  intros
  first
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1]; done)
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1]; omega)
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1]; decide)
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1]; grind)
  | (unfold Play_pre_3_2_2_2_1_s2 Play_post_3_2_2_2_1_s2 at *; simp_all; done)
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1])

theorem trace_post_Play_3_2_2_2_1_s2 : ∀ (i : L0_3_2_2_2_1_s2.Input) (o : L0_3_2_2_2_1_s2.Output), L0_3_2_2_2_1_s2.Spec.pre i → Play_post_3_2_2_2_1_s2 i o → L0_3_2_2_2_1_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1]; done)
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1]; omega)
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1]; decide)
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1]; grind)
  | (unfold Play_pre_3_2_2_2_1_s2 Play_post_3_2_2_2_1_s2 at *; simp_all; done)
  | (simp_all [Play_pre_3_2_2_2_1_s2, Play_post_3_2_2_2_1_s2, L0_3_2_2_2_1_s2.Spec, Play_pre_2_2_3_s1, Play_post_2_2_3_s1, Play_pre_2_2_4_s1, Play_post_2_2_4_s1])

theorem po2_PlaySys : Contract.Refines (PlayContract) PlaySysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_2_2_3_s1 i => exact trace_pre_Play_2_2_3_s1 i h
    | res_2_2_3_s1 o => cases h
    | req_2_2_4_s1 i => exact trace_pre_Play_2_2_4_s1 i h
    | res_2_2_4_s1 o => cases h
    | req_3_2_2_2_1_s2 i => exact trace_pre_Play_3_2_2_2_1_s2 i h
    | res_3_2_2_2_1_s2 o => cases h
  · intro m z hpre h1
    cases m with
    | req_2_2_3_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Play_2_2_3_s1 i o hpre h1⟩
    | res_2_2_3_s1 o => cases hpre
    | req_2_2_4_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Play_2_2_4_s1 i o hpre h1⟩
    | res_2_2_4_s1 o => cases hpre
    | req_3_2_2_2_1_s2 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Play_3_2_2_2_1_s2 i o hpre h1⟩
    | res_3_2_2_2_1_s2 o => cases hpre

theorem system_sound_PlaySys {f : PlaySysMsg → PlaySysMsg}
    (hf : PlayContract.Satisfies f) : PlaySysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_PlaySys hf
