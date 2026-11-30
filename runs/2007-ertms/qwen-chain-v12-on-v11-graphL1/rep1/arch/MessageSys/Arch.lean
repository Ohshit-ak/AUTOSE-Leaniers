import ContractForge
open ContractForge

-- L1 architecture of MessageSys (generated; statements by the harness)

-- locked context sha eb7520f448dc; chain: Message

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_4_8_8_1
-- 4.8.8.1
structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  received : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.received = true ∧
                     (o.message = i.message ↔ true) ∧
                     (o.message ≠ i.message → o.received = false)
end L0_4_8_8_1

namespace L0_4_8_8_5
-- 4.8.8.5
structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  displayed : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.displayed = i.message
end L0_4_8_8_5

namespace L0_4_8_9_1
-- 4.8.9.1
structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.sent = true ∧
                     (o.sent = true ↔ i.message ≠ "")
end L0_4_8_9_1

/-- Messages of MessageSys: a request to and a response from each operation. -/
inductive MessageSysMsg where
  | req_4_8_8_1 (i : L0_4_8_8_1.Input)
  | res_4_8_8_1 (o : L0_4_8_8_1.Output)
  | req_4_8_8_5 (i : L0_4_8_8_5.Input)
  | res_4_8_8_5 (o : L0_4_8_8_5.Output)
  | req_4_8_9_1 (i : L0_4_8_9_1.Input)
  | res_4_8_9_1 (o : L0_4_8_9_1.Output)

/-- The system spec of MessageSys: every L0 spec of the group, one case per operation. -/
def MessageSysSystemSpec : Contract MessageSysMsg MessageSysMsg where
  pre := fun m => match m with
    | .req_4_8_8_1 i => L0_4_8_8_1.Spec.pre i
    | .req_4_8_8_5 i => L0_4_8_8_5.Spec.pre i
    | .req_4_8_9_1 i => L0_4_8_9_1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_4_8_8_1 i => ∃ o, m' = .res_4_8_8_1 o ∧ L0_4_8_8_1.Spec.post i o
    | .req_4_8_8_5 i => ∃ o, m' = .res_4_8_8_5 o ∧ L0_4_8_8_5.Spec.post i o
    | .req_4_8_9_1 i => ∃ o, m' = .res_4_8_9_1 o ∧ L0_4_8_9_1.Spec.post i o
    | _ => False

-- ===== component Message =====

def Message_pre_4_8_8_1 (i : L0_4_8_8_1.Input) : Prop := i.message ≠ ""
def Message_post_4_8_8_1 (i : L0_4_8_8_1.Input) (o : L0_4_8_8_1.Output) : Prop := 
  o.received = true ∧ 
  (o.message = i.message ↔ true) ∧ 
  (o.message ≠ i.message → o.received = false)

def Message_pre_4_8_8_5 (i : L0_4_8_8_5.Input) : Prop := True
def Message_post_4_8_8_5 (i : L0_4_8_8_5.Input) (o : L0_4_8_8_5.Output) : Prop := o.displayed = i.message

def Message_pre_4_8_9_1 (i : L0_4_8_9_1.Input) : Prop := i.message ≠ ""
def Message_post_4_8_9_1 (i : L0_4_8_9_1.Input) (o : L0_4_8_9_1.Output) : Prop := o.sent = true ∧ (o.sent = true ↔ i.message ≠ "")

/-- Component Message: owns 4.8.8.1, 4.8.8.5, 4.8.9.1. -/
def MessageContract : Contract MessageSysMsg MessageSysMsg where
  pre := fun m => match m with
    | .req_4_8_8_1 i => Message_pre_4_8_8_1 i
    | .req_4_8_8_5 i => Message_pre_4_8_8_5 i
    | .req_4_8_9_1 i => Message_pre_4_8_9_1 i
    | _ => True
  post := fun m m' => match m with
    | .req_4_8_8_1 i => ∃ o, m' = .res_4_8_8_1 o ∧ Message_post_4_8_8_1 i o
    | .req_4_8_8_5 i => ∃ o, m' = .res_4_8_8_5 o ∧ Message_post_4_8_8_5 i o
    | .req_4_8_9_1 i => ∃ o, m' = .res_4_8_9_1 o ∧ Message_post_4_8_9_1 i o
    | _ => m' = m

theorem trace_pre_Message_4_8_8_1 : ∀ i : L0_4_8_8_1.Input, L0_4_8_8_1.Spec.pre i → Message_pre_4_8_8_1 i := by
  intros
  first
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1]; done)
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1]; omega)
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1]; decide)
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1]; grind)
  | (unfold Message_pre_4_8_8_1 Message_post_4_8_8_1 at *; simp_all; done)
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1])

theorem trace_post_Message_4_8_8_1 : ∀ (i : L0_4_8_8_1.Input) (o : L0_4_8_8_1.Output), L0_4_8_8_1.Spec.pre i → Message_post_4_8_8_1 i o → L0_4_8_8_1.Spec.post i o := by
  intros
  first
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1]; done)
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1]; omega)
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1]; decide)
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1]; grind)
  | (unfold Message_pre_4_8_8_1 Message_post_4_8_8_1 at *; simp_all; done)
  | (simp_all [Message_pre_4_8_8_1, Message_post_4_8_8_1, L0_4_8_8_1.Spec, Message_pre_4_8_8_5, Message_post_4_8_8_5, Message_pre_4_8_9_1, Message_post_4_8_9_1])

theorem trace_pre_Message_4_8_8_5 : ∀ i : L0_4_8_8_5.Input, L0_4_8_8_5.Spec.pre i → Message_pre_4_8_8_5 i := by
  intros
  first
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1]; done)
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1]; omega)
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1]; decide)
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1]; grind)
  | (unfold Message_pre_4_8_8_5 Message_post_4_8_8_5 at *; simp_all; done)
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1])

theorem trace_post_Message_4_8_8_5 : ∀ (i : L0_4_8_8_5.Input) (o : L0_4_8_8_5.Output), L0_4_8_8_5.Spec.pre i → Message_post_4_8_8_5 i o → L0_4_8_8_5.Spec.post i o := by
  intros
  first
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1]; done)
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1]; omega)
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1]; decide)
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1]; grind)
  | (unfold Message_pre_4_8_8_5 Message_post_4_8_8_5 at *; simp_all; done)
  | (simp_all [Message_pre_4_8_8_5, Message_post_4_8_8_5, L0_4_8_8_5.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_9_1, Message_post_4_8_9_1])

theorem trace_pre_Message_4_8_9_1 : ∀ i : L0_4_8_9_1.Input, L0_4_8_9_1.Spec.pre i → Message_pre_4_8_9_1 i := by
  intros
  first
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5]; done)
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5]; omega)
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5]; decide)
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5]; grind)
  | (unfold Message_pre_4_8_9_1 Message_post_4_8_9_1 at *; simp_all; done)
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5])

theorem trace_post_Message_4_8_9_1 : ∀ (i : L0_4_8_9_1.Input) (o : L0_4_8_9_1.Output), L0_4_8_9_1.Spec.pre i → Message_post_4_8_9_1 i o → L0_4_8_9_1.Spec.post i o := by
  intros
  first
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5]; done)
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5]; omega)
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5]; decide)
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5]; grind)
  | (unfold Message_pre_4_8_9_1 Message_post_4_8_9_1 at *; simp_all; done)
  | (simp_all [Message_pre_4_8_9_1, Message_post_4_8_9_1, L0_4_8_9_1.Spec, Message_pre_4_8_8_1, Message_post_4_8_8_1, Message_pre_4_8_8_5, Message_post_4_8_8_5])

theorem po2_MessageSys : Contract.Refines (MessageContract) MessageSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_4_8_8_1 i => exact trace_pre_Message_4_8_8_1 i h
    | res_4_8_8_1 o => cases h
    | req_4_8_8_5 i => exact trace_pre_Message_4_8_8_5 i h
    | res_4_8_8_5 o => cases h
    | req_4_8_9_1 i => exact trace_pre_Message_4_8_9_1 i h
    | res_4_8_9_1 o => cases h
  · intro m z hpre h1
    cases m with
    | req_4_8_8_1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Message_4_8_8_1 i o hpre h1⟩
    | res_4_8_8_1 o => cases hpre
    | req_4_8_8_5 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Message_4_8_8_5 i o hpre h1⟩
    | res_4_8_8_5 o => cases hpre
    | req_4_8_9_1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Message_4_8_9_1 i o hpre h1⟩
    | res_4_8_9_1 o => cases hpre

theorem system_sound_MessageSys {f : MessageSysMsg → MessageSysMsg}
    (hf : MessageContract.Satisfies f) : MessageSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_MessageSys hf
