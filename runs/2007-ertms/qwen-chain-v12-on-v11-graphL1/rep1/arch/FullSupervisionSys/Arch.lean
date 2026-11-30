import ContractForge
open ContractForge

-- L1 architecture of FullSupervisionSys (generated; statements by the harness)

-- locked context sha 51ad98eae480; chain: FullSupervision

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_4_1_5_1a
-- 4.1.5.1a
structure Input where
  movementAuthorityReceived : Bool
  allNecessaryInfoReceived  : Bool
  deriving DecidableEq, Repr

structure Output where
  inFullSupervision : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.movementAuthorityReceived ∧ i.allNecessaryInfoReceived
  post := fun i o => (o.inFullSupervision = true ↔ i.movementAuthorityReceived ∧ i.allNecessaryInfoReceived)
end L0_4_1_5_1a

namespace L0_4_1_5_5
-- 4.1.5.5
structure Input where
  active : Bool
  shuntingSelected : Bool
  partialSupervisionInfoReceived : Bool
  fullSupervision : Bool
  deriving DecidableEq, Repr

structure Output where
  fullSupervision : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.active
  post := fun i o => o.fullSupervision ↔
    (¬i.shuntingSelected ∧ ¬i.partialSupervisionInfoReceived) ∨
    (i.shuntingSelected ∨ i.partialSupervisionInfoReceived) ∧
    (o.fullSupervision = i.fullSupervision ↔
     (i.shuntingSelected ∨ i.partialSupervisionInfoReceived))
end L0_4_1_5_5

/-- Messages of FullSupervisionSys: a request to and a response from each operation. -/
inductive FullSupervisionSysMsg where
  | req_4_1_5_1a (i : L0_4_1_5_1a.Input)
  | res_4_1_5_1a (o : L0_4_1_5_1a.Output)
  | req_4_1_5_5 (i : L0_4_1_5_5.Input)
  | res_4_1_5_5 (o : L0_4_1_5_5.Output)

/-- The system spec of FullSupervisionSys: every L0 spec of the group, one case per operation. -/
def FullSupervisionSysSystemSpec : Contract FullSupervisionSysMsg FullSupervisionSysMsg where
  pre := fun m => match m with
    | .req_4_1_5_1a i => L0_4_1_5_1a.Spec.pre i
    | .req_4_1_5_5 i => L0_4_1_5_5.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_4_1_5_1a i => ∃ o, m' = .res_4_1_5_1a o ∧ L0_4_1_5_1a.Spec.post i o
    | .req_4_1_5_5 i => ∃ o, m' = .res_4_1_5_5 o ∧ L0_4_1_5_5.Spec.post i o
    | _ => False

-- ===== component FullSupervision =====

def FullSupervision_pre_4_1_5_1a (i : L0_4_1_5_1a.Input) : Prop := i.movementAuthorityReceived ∧ i.allNecessaryInfoReceived
def FullSupervision_post_4_1_5_1a (i : L0_4_1_5_1a.Input) (o : L0_4_1_5_1a.Output) : Prop := (o.inFullSupervision = true ↔ i.movementAuthorityReceived ∧ i.allNecessaryInfoReceived)

def FullSupervision_pre_4_1_5_5 (i : L0_4_1_5_5.Input) : Prop := i.active
def FullSupervision_post_4_1_5_5 (i : L0_4_1_5_5.Input) (o : L0_4_1_5_5.Output) : Prop := 
  o.fullSupervision ↔ 
  (¬i.shuntingSelected ∧ ¬i.partialSupervisionInfoReceived) ∨ 
  (i.shuntingSelected ∨ i.partialSupervisionInfoReceived) ∧ 
  (o.fullSupervision = i.fullSupervision ↔ 
   (i.shuntingSelected ∨ i.partialSupervisionInfoReceived))

/-- Component FullSupervision: owns 4.1.5.1a, 4.1.5.5. -/
def FullSupervisionContract : Contract FullSupervisionSysMsg FullSupervisionSysMsg where
  pre := fun m => match m with
    | .req_4_1_5_1a i => FullSupervision_pre_4_1_5_1a i
    | .req_4_1_5_5 i => FullSupervision_pre_4_1_5_5 i
    | _ => True
  post := fun m m' => match m with
    | .req_4_1_5_1a i => ∃ o, m' = .res_4_1_5_1a o ∧ FullSupervision_post_4_1_5_1a i o
    | .req_4_1_5_5 i => ∃ o, m' = .res_4_1_5_5 o ∧ FullSupervision_post_4_1_5_5 i o
    | _ => m' = m

theorem trace_pre_FullSupervision_4_1_5_1a : ∀ i : L0_4_1_5_1a.Input, L0_4_1_5_1a.Spec.pre i → FullSupervision_pre_4_1_5_1a i := by
  intros
  first
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5]; done)
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5]; omega)
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5]; decide)
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5]; grind)
  | (unfold FullSupervision_pre_4_1_5_1a FullSupervision_post_4_1_5_1a at *; simp_all; done)
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5])

theorem trace_post_FullSupervision_4_1_5_1a : ∀ (i : L0_4_1_5_1a.Input) (o : L0_4_1_5_1a.Output), L0_4_1_5_1a.Spec.pre i → FullSupervision_post_4_1_5_1a i o → L0_4_1_5_1a.Spec.post i o := by
  intros
  first
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5]; done)
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5]; omega)
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5]; decide)
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5]; grind)
  | (unfold FullSupervision_pre_4_1_5_1a FullSupervision_post_4_1_5_1a at *; simp_all; done)
  | (simp_all [FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a, L0_4_1_5_1a.Spec, FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5])

theorem trace_pre_FullSupervision_4_1_5_5 : ∀ i : L0_4_1_5_5.Input, L0_4_1_5_5.Spec.pre i → FullSupervision_pre_4_1_5_5 i := by
  intros
  first
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a]; done)
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a]; omega)
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a]; decide)
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a]; grind)
  | (unfold FullSupervision_pre_4_1_5_5 FullSupervision_post_4_1_5_5 at *; simp_all; done)
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a])

theorem trace_post_FullSupervision_4_1_5_5 : ∀ (i : L0_4_1_5_5.Input) (o : L0_4_1_5_5.Output), L0_4_1_5_5.Spec.pre i → FullSupervision_post_4_1_5_5 i o → L0_4_1_5_5.Spec.post i o := by
  intros
  first
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a]; done)
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a]; omega)
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a]; decide)
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a]; grind)
  | (unfold FullSupervision_pre_4_1_5_5 FullSupervision_post_4_1_5_5 at *; simp_all; done)
  | (simp_all [FullSupervision_pre_4_1_5_5, FullSupervision_post_4_1_5_5, L0_4_1_5_5.Spec, FullSupervision_pre_4_1_5_1a, FullSupervision_post_4_1_5_1a])

theorem po2_FullSupervisionSys : Contract.Refines (FullSupervisionContract) FullSupervisionSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_4_1_5_1a i => exact trace_pre_FullSupervision_4_1_5_1a i h
    | res_4_1_5_1a o => cases h
    | req_4_1_5_5 i => exact trace_pre_FullSupervision_4_1_5_5 i h
    | res_4_1_5_5 o => cases h
  · intro m z hpre h1
    cases m with
    | req_4_1_5_1a i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_FullSupervision_4_1_5_1a i o hpre h1⟩
    | res_4_1_5_1a o => cases hpre
    | req_4_1_5_5 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_FullSupervision_4_1_5_5 i o hpre h1⟩
    | res_4_1_5_5 o => cases hpre

theorem system_sound_FullSupervisionSys {f : FullSupervisionSysMsg → FullSupervisionSysMsg}
    (hf : FullSupervisionContract.Satisfies f) : FullSupervisionSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_FullSupervisionSys hf
