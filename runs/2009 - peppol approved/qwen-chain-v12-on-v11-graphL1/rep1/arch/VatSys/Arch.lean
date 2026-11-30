import ContractForge
open ContractForge

-- L1 architecture of VatSys (generated; statements by the harness)

-- locked context sha c3e3be4ae936; chain: Vat

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_2_3_2_1_s3
-- 2.3.2.1/S3
structure Input where
  companyRegistrationNumber : String
  vatNumber                 : String
  socialInsuranceNumber     : String
  deriving DecidableEq, Repr

structure Output where
  accountCreated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.companyRegistrationNumber ≠ "" ∧
                  i.vatNumber ≠ "" ∧
                  i.socialInsuranceNumber ≠ ""
  post := fun i o => o.accountCreated = true ↔
    (i.companyRegistrationNumber ≠ "" ∧
     i.vatNumber ≠ "" ∧
     i.socialInsuranceNumber ≠ "")
end L0_2_3_2_1_s3

namespace L0_2_3_2_4_s7
-- 2.3.2.4/S7
structure Input where
  companyRegNum : String
  vatNum        : String
  socialInsNum  : String
  deriving DecidableEq, Repr

structure Output where
  accepted     : Bool
  message      : String
  companyRegNum : String
  vatNum        : String
  socialInsNum  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.companyRegNum ≠ "" ∨ i.vatNum ≠ "" ∨ i.socialInsNum ≠ ""
  post := fun i o => (o.accepted = true ↔
    (i.companyRegNum ≠ "" ∨ i.vatNum ≠ "" ∨ i.socialInsNum ≠ "")) ∧
    (o.accepted = false → o.message = "No valid economic operator data provided.") ∧
    (o.accepted = true → o.message = "Economic operator data accepted.") ∧
    (o.accepted = true → o.companyRegNum = i.companyRegNum) ∧
    (o.accepted = true → o.vatNum = i.vatNum) ∧
    (o.accepted = true → o.socialInsNum = i.socialInsNum)
end L0_2_3_2_4_s7

/-- Messages of VatSys: a request to and a response from each operation. -/
inductive VatSysMsg where
  | req_2_3_2_1_s3 (i : L0_2_3_2_1_s3.Input)
  | res_2_3_2_1_s3 (o : L0_2_3_2_1_s3.Output)
  | req_2_3_2_4_s7 (i : L0_2_3_2_4_s7.Input)
  | res_2_3_2_4_s7 (o : L0_2_3_2_4_s7.Output)

/-- The system spec of VatSys: every L0 spec of the group, one case per operation. -/
def VatSysSystemSpec : Contract VatSysMsg VatSysMsg where
  pre := fun m => match m with
    | .req_2_3_2_1_s3 i => L0_2_3_2_1_s3.Spec.pre i
    | .req_2_3_2_4_s7 i => L0_2_3_2_4_s7.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_2_3_2_1_s3 i => ∃ o, m' = .res_2_3_2_1_s3 o ∧ L0_2_3_2_1_s3.Spec.post i o
    | .req_2_3_2_4_s7 i => ∃ o, m' = .res_2_3_2_4_s7 o ∧ L0_2_3_2_4_s7.Spec.post i o
    | _ => False

-- ===== component Vat =====

def Vat_pre_2_3_2_1_s3 (i : L0_2_3_2_1_s3.Input) : Prop := 
  i.companyRegistrationNumber ≠ "" ∧ 
  i.vatNumber ≠ "" ∧ 
  i.socialInsuranceNumber ≠ ""

def Vat_post_2_3_2_1_s3 (i : L0_2_3_2_1_s3.Input) (o : L0_2_3_2_1_s3.Output) : Prop := 
  o.accountCreated = true ↔ 
  (i.companyRegistrationNumber ≠ "" ∧ 
   i.vatNumber ≠ "" ∧ 
   i.socialInsuranceNumber ≠ "")

def Vat_pre_2_3_2_4_s7 (i : L0_2_3_2_4_s7.Input) : Prop := i.companyRegNum ≠ "" ∨ i.vatNum ≠ "" ∨ i.socialInsNum ≠ ""

def Vat_post_2_3_2_4_s7 (i : L0_2_3_2_4_s7.Input) (o : L0_2_3_2_4_s7.Output) : Prop := 
  (o.accepted = true ↔ (i.companyRegNum ≠ "" ∨ i.vatNum ≠ "" ∨ i.socialInsNum ≠ "")) ∧
  (o.accepted = false → o.message = "No valid economic operator data provided.") ∧
  (o.accepted = true → o.message = "Economic operator data accepted.") ∧
  (o.accepted = true → o.companyRegNum = i.companyRegNum) ∧
  (o.accepted = true → o.vatNum = i.vatNum) ∧
  (o.accepted = true → o.socialInsNum = i.socialInsNum)

/-- Component Vat: owns 2.3.2.1/S3, 2.3.2.4/S7. -/
def VatContract : Contract VatSysMsg VatSysMsg where
  pre := fun m => match m with
    | .req_2_3_2_1_s3 i => Vat_pre_2_3_2_1_s3 i
    | .req_2_3_2_4_s7 i => Vat_pre_2_3_2_4_s7 i
    | _ => True
  post := fun m m' => match m with
    | .req_2_3_2_1_s3 i => ∃ o, m' = .res_2_3_2_1_s3 o ∧ Vat_post_2_3_2_1_s3 i o
    | .req_2_3_2_4_s7 i => ∃ o, m' = .res_2_3_2_4_s7 o ∧ Vat_post_2_3_2_4_s7 i o
    | _ => m' = m

theorem trace_pre_Vat_2_3_2_1_s3 : ∀ i : L0_2_3_2_1_s3.Input, L0_2_3_2_1_s3.Spec.pre i → Vat_pre_2_3_2_1_s3 i := by
  intros
  first
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7]; done)
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7]; omega)
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7]; decide)
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7]; grind)
  | (unfold Vat_pre_2_3_2_1_s3 Vat_post_2_3_2_1_s3 at *; simp_all; done)
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7])

theorem trace_post_Vat_2_3_2_1_s3 : ∀ (i : L0_2_3_2_1_s3.Input) (o : L0_2_3_2_1_s3.Output), L0_2_3_2_1_s3.Spec.pre i → Vat_post_2_3_2_1_s3 i o → L0_2_3_2_1_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7]; done)
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7]; omega)
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7]; decide)
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7]; grind)
  | (unfold Vat_pre_2_3_2_1_s3 Vat_post_2_3_2_1_s3 at *; simp_all; done)
  | (simp_all [Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3, L0_2_3_2_1_s3.Spec, Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7])

theorem trace_pre_Vat_2_3_2_4_s7 : ∀ i : L0_2_3_2_4_s7.Input, L0_2_3_2_4_s7.Spec.pre i → Vat_pre_2_3_2_4_s7 i := by
  intros
  first
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3]; done)
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3]; omega)
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3]; decide)
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3]; grind)
  | (unfold Vat_pre_2_3_2_4_s7 Vat_post_2_3_2_4_s7 at *; simp_all; done)
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3])

theorem trace_post_Vat_2_3_2_4_s7 : ∀ (i : L0_2_3_2_4_s7.Input) (o : L0_2_3_2_4_s7.Output), L0_2_3_2_4_s7.Spec.pre i → Vat_post_2_3_2_4_s7 i o → L0_2_3_2_4_s7.Spec.post i o := by
  intros
  first
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3]; done)
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3]; omega)
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3]; decide)
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3]; grind)
  | (unfold Vat_pre_2_3_2_4_s7 Vat_post_2_3_2_4_s7 at *; simp_all; done)
  | (simp_all [Vat_pre_2_3_2_4_s7, Vat_post_2_3_2_4_s7, L0_2_3_2_4_s7.Spec, Vat_pre_2_3_2_1_s3, Vat_post_2_3_2_1_s3])

theorem po2_VatSys : Contract.Refines (VatContract) VatSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_2_3_2_1_s3 i => exact trace_pre_Vat_2_3_2_1_s3 i h
    | res_2_3_2_1_s3 o => cases h
    | req_2_3_2_4_s7 i => exact trace_pre_Vat_2_3_2_4_s7 i h
    | res_2_3_2_4_s7 o => cases h
  · intro m z hpre h1
    cases m with
    | req_2_3_2_1_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Vat_2_3_2_1_s3 i o hpre h1⟩
    | res_2_3_2_1_s3 o => cases hpre
    | req_2_3_2_4_s7 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Vat_2_3_2_4_s7 i o hpre h1⟩
    | res_2_3_2_4_s7 o => cases hpre

theorem system_sound_VatSys {f : VatSysMsg → VatSysMsg}
    (hf : VatContract.Satisfies f) : VatSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_VatSys hf
