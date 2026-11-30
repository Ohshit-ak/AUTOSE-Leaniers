import ContractForge
open ContractForge

-- L1 architecture of DatumSys (generated; statements by the harness)

-- locked context sha c71a42dd8102; chain: Datum

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_2_14_4_i3
-- 2.14.4/I3
structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  result : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.result = i.data ∧
                     (o.result ≠ i.data → o.result = "self-contained")
end L0_2_14_4_i3

namespace L0_2_9_2_1_i6
-- 2.9.2.1/I6
structure Input where
  largestInstrumentData : Nat
  deriving DecidableEq, Repr

structure Output where
  retainedData : Nat
  interactiveData : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.retainedData = 7 * i.largestInstrumentData ∧
                     o.interactiveData = 3 * i.largestInstrumentData
end L0_2_9_2_1_i6

namespace L0_4_2_2_1_s3
-- 4.2.2.1/S3
structure Input where
  videoData : List String
  deriving DecidableEq, Repr

structure Output where
  encodedData : List String
  transferred : Bool
  deriving DecidableEq, Repr

-- IMPL: Digital encoding and WAN transfer

def Spec : Contract Input Output where
  pre  := fun i => i.videoData.length > 0
  post := fun i o => o.transferred = true ∧
                     o.encodedData.length = i.videoData.length ∧
                     ∀ j ∈ o.encodedData, j ≠ ""
end L0_4_2_2_1_s3

/-- Messages of DatumSys: a request to and a response from each operation. -/
inductive DatumSysMsg where
  | req_2_14_4_i3 (i : L0_2_14_4_i3.Input)
  | res_2_14_4_i3 (o : L0_2_14_4_i3.Output)
  | req_2_9_2_1_i6 (i : L0_2_9_2_1_i6.Input)
  | res_2_9_2_1_i6 (o : L0_2_9_2_1_i6.Output)
  | req_4_2_2_1_s3 (i : L0_4_2_2_1_s3.Input)
  | res_4_2_2_1_s3 (o : L0_4_2_2_1_s3.Output)

/-- The system spec of DatumSys: every L0 spec of the group, one case per operation. -/
def DatumSysSystemSpec : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_2_14_4_i3 i => L0_2_14_4_i3.Spec.pre i
    | .req_2_9_2_1_i6 i => L0_2_9_2_1_i6.Spec.pre i
    | .req_4_2_2_1_s3 i => L0_4_2_2_1_s3.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_2_14_4_i3 i => ∃ o, m' = .res_2_14_4_i3 o ∧ L0_2_14_4_i3.Spec.post i o
    | .req_2_9_2_1_i6 i => ∃ o, m' = .res_2_9_2_1_i6 o ∧ L0_2_9_2_1_i6.Spec.post i o
    | .req_4_2_2_1_s3 i => ∃ o, m' = .res_4_2_2_1_s3 o ∧ L0_4_2_2_1_s3.Spec.post i o
    | _ => False

-- ===== component Datum =====

def Datum_pre_2_14_4_i3 (i : L0_2_14_4_i3.Input) : Prop := True
def Datum_post_2_14_4_i3 (i : L0_2_14_4_i3.Input) (o : L0_2_14_4_i3.Output) : Prop := 
  o.result = i.data ∧ (o.result ≠ i.data → o.result = "self-contained")

def Datum_pre_2_9_2_1_i6 (i : L0_2_9_2_1_i6.Input) : Prop := True
def Datum_post_2_9_2_1_i6 (i : L0_2_9_2_1_i6.Input) (o : L0_2_9_2_1_i6.Output) : Prop :=
  o.retainedData = 7 * i.largestInstrumentData ∧
  o.interactiveData = 3 * i.largestInstrumentData

def Datum_pre_4_2_2_1_s3 (i : L0_4_2_2_1_s3.Input) : Prop := i.videoData.length > 0
def Datum_post_4_2_2_1_s3 (i : L0_4_2_2_1_s3.Input) (o : L0_4_2_2_1_s3.Output) : Prop := 
  o.transferred = true ∧ 
  o.encodedData.length = i.videoData.length ∧ 
  ∀ j, j ∈ o.encodedData → j ≠ ""

/-- Component Datum: owns 2.14.4/I3, 2.9.2.1/I6, 4.2.2.1/S3. -/
def DatumContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_2_14_4_i3 i => Datum_pre_2_14_4_i3 i
    | .req_2_9_2_1_i6 i => Datum_pre_2_9_2_1_i6 i
    | .req_4_2_2_1_s3 i => Datum_pre_4_2_2_1_s3 i
    | _ => True
  post := fun m m' => match m with
    | .req_2_14_4_i3 i => ∃ o, m' = .res_2_14_4_i3 o ∧ Datum_post_2_14_4_i3 i o
    | .req_2_9_2_1_i6 i => ∃ o, m' = .res_2_9_2_1_i6 o ∧ Datum_post_2_9_2_1_i6 i o
    | .req_4_2_2_1_s3 i => ∃ o, m' = .res_4_2_2_1_s3 o ∧ Datum_post_4_2_2_1_s3 i o
    | _ => m' = m

theorem trace_pre_Datum_2_14_4_i3 : ∀ i : L0_2_14_4_i3.Input, L0_2_14_4_i3.Spec.pre i → Datum_pre_2_14_4_i3 i := by
  intros
  first
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; done)
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; omega)
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; decide)
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; grind)
  | (unfold Datum_pre_2_14_4_i3 Datum_post_2_14_4_i3 at *; simp_all; done)
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3])

theorem trace_post_Datum_2_14_4_i3 : ∀ (i : L0_2_14_4_i3.Input) (o : L0_2_14_4_i3.Output), L0_2_14_4_i3.Spec.pre i → Datum_post_2_14_4_i3 i o → L0_2_14_4_i3.Spec.post i o := by
  intros
  first
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; done)
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; omega)
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; decide)
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; grind)
  | (unfold Datum_pre_2_14_4_i3 Datum_post_2_14_4_i3 at *; simp_all; done)
  | (simp_all [Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, L0_2_14_4_i3.Spec, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3])

theorem trace_pre_Datum_2_9_2_1_i6 : ∀ i : L0_2_9_2_1_i6.Input, L0_2_9_2_1_i6.Spec.pre i → Datum_pre_2_9_2_1_i6 i := by
  intros
  first
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; done)
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; omega)
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; decide)
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; grind)
  | (unfold Datum_pre_2_9_2_1_i6 Datum_post_2_9_2_1_i6 at *; simp_all; done)
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3])

theorem trace_post_Datum_2_9_2_1_i6 : ∀ (i : L0_2_9_2_1_i6.Input) (o : L0_2_9_2_1_i6.Output), L0_2_9_2_1_i6.Spec.pre i → Datum_post_2_9_2_1_i6 i o → L0_2_9_2_1_i6.Spec.post i o := by
  intros
  first
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; done)
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; omega)
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; decide)
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3]; grind)
  | (unfold Datum_pre_2_9_2_1_i6 Datum_post_2_9_2_1_i6 at *; simp_all; done)
  | (simp_all [Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6, L0_2_9_2_1_i6.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3])

theorem trace_pre_Datum_4_2_2_1_s3 : ∀ i : L0_4_2_2_1_s3.Input, L0_4_2_2_1_s3.Spec.pre i → Datum_pre_4_2_2_1_s3 i := by
  intros
  first
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6]; done)
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6]; omega)
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6]; decide)
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6]; grind)
  | (unfold Datum_pre_4_2_2_1_s3 Datum_post_4_2_2_1_s3 at *; simp_all; done)
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6])

theorem trace_post_Datum_4_2_2_1_s3 : ∀ (i : L0_4_2_2_1_s3.Input) (o : L0_4_2_2_1_s3.Output), L0_4_2_2_1_s3.Spec.pre i → Datum_post_4_2_2_1_s3 i o → L0_4_2_2_1_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6]; done)
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6]; omega)
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6]; decide)
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6]; grind)
  | (unfold Datum_pre_4_2_2_1_s3 Datum_post_4_2_2_1_s3 at *; simp_all; done)
  | (simp_all [Datum_pre_4_2_2_1_s3, Datum_post_4_2_2_1_s3, L0_4_2_2_1_s3.Spec, Datum_pre_2_14_4_i3, Datum_post_2_14_4_i3, Datum_pre_2_9_2_1_i6, Datum_post_2_9_2_1_i6])

theorem po2_DatumSys : Contract.Refines (DatumContract) DatumSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_2_14_4_i3 i => exact trace_pre_Datum_2_14_4_i3 i h
    | res_2_14_4_i3 o => cases h
    | req_2_9_2_1_i6 i => exact trace_pre_Datum_2_9_2_1_i6 i h
    | res_2_9_2_1_i6 o => cases h
    | req_4_2_2_1_s3 i => exact trace_pre_Datum_4_2_2_1_s3 i h
    | res_4_2_2_1_s3 o => cases h
  · intro m z hpre h1
    cases m with
    | req_2_14_4_i3 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Datum_2_14_4_i3 i o hpre h1⟩
    | res_2_14_4_i3 o => cases hpre
    | req_2_9_2_1_i6 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Datum_2_9_2_1_i6 i o hpre h1⟩
    | res_2_9_2_1_i6 o => cases hpre
    | req_4_2_2_1_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Datum_4_2_2_1_s3 i o hpre h1⟩
    | res_4_2_2_1_s3 o => cases hpre

theorem system_sound_DatumSys {f : DatumSysMsg → DatumSysMsg}
    (hf : DatumContract.Satisfies f) : DatumSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_DatumSys hf
