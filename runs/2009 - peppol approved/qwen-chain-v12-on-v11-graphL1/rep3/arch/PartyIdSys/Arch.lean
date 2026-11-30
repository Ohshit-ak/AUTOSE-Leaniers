import ContractForge
open ContractForge

-- L1 architecture of PartyIdSys (generated; statements by the harness)

-- locked context sha ec58b1a2952c; chain: PartyId

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_3_4_2_4_s3
-- 3.4.2.4/S3
structure Input where
  partyId : String
  partyType : String
  deriving DecidableEq, Repr

structure Output where
  partyId : String
  partyType : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.partyId ≠ ""
  post := fun i o => o.partyId = i.partyId ∧ o.partyType = i.partyType
end L0_3_4_2_4_s3

namespace L0_3_4_2_6_s3
-- 3.4.2.6/S3
structure Input where
  partyId : String
  verifiedAddresses : List String
  deriving DecidableEq, Repr

structure Output where
  electronicAddress : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.partyId ≠ "" ∧ i.verifiedAddresses.Nodup
  post := fun i o => o.electronicAddress ∈ i.verifiedAddresses ∧
                     (o.electronicAddress = i.verifiedAddresses.headD "" ↔
                      i.verifiedAddresses.length = 1)
end L0_3_4_2_6_s3

/-- Messages of PartyIdSys: a request to and a response from each operation. -/
inductive PartyIdSysMsg where
  | req_3_4_2_4_s3 (i : L0_3_4_2_4_s3.Input)
  | res_3_4_2_4_s3 (o : L0_3_4_2_4_s3.Output)
  | req_3_4_2_6_s3 (i : L0_3_4_2_6_s3.Input)
  | res_3_4_2_6_s3 (o : L0_3_4_2_6_s3.Output)

/-- The system spec of PartyIdSys: every L0 spec of the group, one case per operation. -/
def PartyIdSysSystemSpec : Contract PartyIdSysMsg PartyIdSysMsg where
  pre := fun m => match m with
    | .req_3_4_2_4_s3 i => L0_3_4_2_4_s3.Spec.pre i
    | .req_3_4_2_6_s3 i => L0_3_4_2_6_s3.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_3_4_2_4_s3 i => ∃ o, m' = .res_3_4_2_4_s3 o ∧ L0_3_4_2_4_s3.Spec.post i o
    | .req_3_4_2_6_s3 i => ∃ o, m' = .res_3_4_2_6_s3 o ∧ L0_3_4_2_6_s3.Spec.post i o
    | _ => False

-- ===== component PartyId =====

def PartyId_pre_3_4_2_4_s3 (i : L0_3_4_2_4_s3.Input) : Prop := i.partyId ≠ ""
def PartyId_post_3_4_2_4_s3 (i : L0_3_4_2_4_s3.Input) (o : L0_3_4_2_4_s3.Output) : Prop := o.partyId = i.partyId ∧ o.partyType = i.partyType

def PartyId_pre_3_4_2_6_s3 (i : L0_3_4_2_6_s3.Input) : Prop := i.partyId ≠ "" ∧ i.verifiedAddresses.Nodup
def PartyId_post_3_4_2_6_s3 (i : L0_3_4_2_6_s3.Input) (o : L0_3_4_2_6_s3.Output) : Prop := o.electronicAddress ∈ i.verifiedAddresses ∧ (o.electronicAddress = i.verifiedAddresses.headD "" ↔ i.verifiedAddresses.length = 1)

/-- Component PartyId: owns 3.4.2.4/S3, 3.4.2.6/S3. -/
def PartyIdContract : Contract PartyIdSysMsg PartyIdSysMsg where
  pre := fun m => match m with
    | .req_3_4_2_4_s3 i => PartyId_pre_3_4_2_4_s3 i
    | .req_3_4_2_6_s3 i => PartyId_pre_3_4_2_6_s3 i
    | _ => True
  post := fun m m' => match m with
    | .req_3_4_2_4_s3 i => ∃ o, m' = .res_3_4_2_4_s3 o ∧ PartyId_post_3_4_2_4_s3 i o
    | .req_3_4_2_6_s3 i => ∃ o, m' = .res_3_4_2_6_s3 o ∧ PartyId_post_3_4_2_6_s3 i o
    | _ => m' = m

theorem trace_pre_PartyId_3_4_2_4_s3 : ∀ i : L0_3_4_2_4_s3.Input, L0_3_4_2_4_s3.Spec.pre i → PartyId_pre_3_4_2_4_s3 i := by
  intros
  first
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3]; done)
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3]; omega)
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3]; decide)
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3]; grind)
  | (unfold PartyId_pre_3_4_2_4_s3 PartyId_post_3_4_2_4_s3 at *; simp_all; done)
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3])

theorem trace_post_PartyId_3_4_2_4_s3 : ∀ (i : L0_3_4_2_4_s3.Input) (o : L0_3_4_2_4_s3.Output), L0_3_4_2_4_s3.Spec.pre i → PartyId_post_3_4_2_4_s3 i o → L0_3_4_2_4_s3.Spec.post i o := by
  intros
  first
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3]; done)
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3]; omega)
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3]; decide)
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3]; grind)
  | (unfold PartyId_pre_3_4_2_4_s3 PartyId_post_3_4_2_4_s3 at *; simp_all; done)
  | (simp_all [PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3, L0_3_4_2_4_s3.Spec, PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3])

theorem trace_pre_PartyId_3_4_2_6_s3 : ∀ i : L0_3_4_2_6_s3.Input, L0_3_4_2_6_s3.Spec.pre i → PartyId_pre_3_4_2_6_s3 i := by
  intros
  first
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3]; done)
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3]; omega)
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3]; decide)
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3]; grind)
  | (unfold PartyId_pre_3_4_2_6_s3 PartyId_post_3_4_2_6_s3 at *; simp_all; done)
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3])

theorem trace_post_PartyId_3_4_2_6_s3 : ∀ (i : L0_3_4_2_6_s3.Input) (o : L0_3_4_2_6_s3.Output), L0_3_4_2_6_s3.Spec.pre i → PartyId_post_3_4_2_6_s3 i o → L0_3_4_2_6_s3.Spec.post i o := by
  intros
  first
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3]; done)
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3]; omega)
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3]; decide)
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3]; grind)
  | (unfold PartyId_pre_3_4_2_6_s3 PartyId_post_3_4_2_6_s3 at *; simp_all; done)
  | (simp_all [PartyId_pre_3_4_2_6_s3, PartyId_post_3_4_2_6_s3, L0_3_4_2_6_s3.Spec, PartyId_pre_3_4_2_4_s3, PartyId_post_3_4_2_4_s3])

theorem po2_PartyIdSys : Contract.Refines (PartyIdContract) PartyIdSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_3_4_2_4_s3 i => exact trace_pre_PartyId_3_4_2_4_s3 i h
    | res_3_4_2_4_s3 o => cases h
    | req_3_4_2_6_s3 i => exact trace_pre_PartyId_3_4_2_6_s3 i h
    | res_3_4_2_6_s3 o => cases h
  · intro m z hpre h1
    cases m with
    | req_3_4_2_4_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_PartyId_3_4_2_4_s3 i o hpre h1⟩
    | res_3_4_2_4_s3 o => cases hpre
    | req_3_4_2_6_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_PartyId_3_4_2_6_s3 i o hpre h1⟩
    | res_3_4_2_6_s3 o => cases hpre

theorem system_sound_PartyIdSys {f : PartyIdSysMsg → PartyIdSysMsg}
    (hf : PartyIdContract.Satisfies f) : PartyIdSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_PartyIdSys hf
