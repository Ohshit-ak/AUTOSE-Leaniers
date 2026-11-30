import ContractForge
open ContractForge

-- L1 architecture of HardwareSys (generated; statements by the harness)

-- locked context sha 107255214a75; chain: Hardware

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_3_11_6_s1
-- 3.11.6/S1
structure Input where
  hardware : String
  software : String
  deriving DecidableEq, Repr

structure Output where
  hardware : String
  software : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.hardware = "generic" ∨ i.software = "cross-platform"
  post := fun i o => o.hardware = "generic" ∧ o.software = "cross-platform"
end L0_3_11_6_s1

namespace L0_3_8_1_s1
-- 3.8.1/S1
structure Input where
  clearance : String
  sensitivities : List String
  deriving DecidableEq, Repr

structure Output where
  riskIndex : Nat
  securityRequirements : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.clearance ≠ "" ∧ i.sensitivities.Nodup
  post := fun i o => o.riskIndex = 1 + i.sensitivities.length ∧
                     o.securityRequirements.length = 3 ∧
                     (∀ req ∈ o.securityRequirements, req = "Requirement1" ∨ req = "Requirement2" ∨ req = "Requirement3")
end L0_3_8_1_s1

namespace L0_3_8_3_s1
-- 3.8.3/S1
structure Input where
  riskIndex : Nat
  hardware  : String
  software  : String
  docs     : String
  sensitiveInfo : String
  deriving DecidableEq, Repr

structure Output where
  approvedLevel : Nat
  hardwareProtected : Bool
  softwareProtected : Bool
  docsProtected : Bool
  sensitiveInfoProtected : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.riskIndex > 0
  post := fun i o => o.approvedLevel = i.riskIndex ∧
                     o.hardwareProtected = true ∧
                     o.softwareProtected = true ∧
                     o.docsProtected = true ∧
                     o.sensitiveInfoProtected = true
end L0_3_8_3_s1

/-- Messages of HardwareSys: a request to and a response from each operation. -/
inductive HardwareSysMsg where
  | req_3_11_6_s1 (i : L0_3_11_6_s1.Input)
  | res_3_11_6_s1 (o : L0_3_11_6_s1.Output)
  | req_3_8_1_s1 (i : L0_3_8_1_s1.Input)
  | res_3_8_1_s1 (o : L0_3_8_1_s1.Output)
  | req_3_8_3_s1 (i : L0_3_8_3_s1.Input)
  | res_3_8_3_s1 (o : L0_3_8_3_s1.Output)

/-- The system spec of HardwareSys: every L0 spec of the group, one case per operation. -/
def HardwareSysSystemSpec : Contract HardwareSysMsg HardwareSysMsg where
  pre := fun m => match m with
    | .req_3_11_6_s1 i => L0_3_11_6_s1.Spec.pre i
    | .req_3_8_1_s1 i => L0_3_8_1_s1.Spec.pre i
    | .req_3_8_3_s1 i => L0_3_8_3_s1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_3_11_6_s1 i => ∃ o, m' = .res_3_11_6_s1 o ∧ L0_3_11_6_s1.Spec.post i o
    | .req_3_8_1_s1 i => ∃ o, m' = .res_3_8_1_s1 o ∧ L0_3_8_1_s1.Spec.post i o
    | .req_3_8_3_s1 i => ∃ o, m' = .res_3_8_3_s1 o ∧ L0_3_8_3_s1.Spec.post i o
    | _ => False

-- ===== component Hardware =====

def Hardware_pre_3_11_6_s1 (i : L0_3_11_6_s1.Input) : Prop := i.hardware = "generic" ∨ i.software = "cross-platform"
def Hardware_post_3_11_6_s1 (i : L0_3_11_6_s1.Input) (o : L0_3_11_6_s1.Output) : Prop := o.hardware = "generic" ∧ o.software = "cross-platform"

def Hardware_pre_3_8_1_s1 (i : L0_3_8_1_s1.Input) : Prop := i.clearance ≠ "" ∧ i.sensitivities.Nodup
def Hardware_post_3_8_1_s1 (i : L0_3_8_1_s1.Input) (o : L0_3_8_1_s1.Output) : Prop := 
  o.riskIndex = 1 + i.sensitivities.length ∧
  o.securityRequirements.length = 3 ∧
  ∀ req ∈ o.securityRequirements, req = "Requirement1" ∨ req = "Requirement2" ∨ req = "Requirement3"

def Hardware_pre_3_8_3_s1 (i : L0_3_8_3_s1.Input) : Prop := i.riskIndex > 0
def Hardware_post_3_8_3_s1 (i : L0_3_8_3_s1.Input) (o : L0_3_8_3_s1.Output) : Prop := 
  o.approvedLevel = i.riskIndex ∧
  o.hardwareProtected = true ∧
  o.softwareProtected = true ∧
  o.docsProtected = true ∧
  o.sensitiveInfoProtected = true

/-- Component Hardware: owns 3.11.6/S1, 3.8.1/S1, 3.8.3/S1. -/
def HardwareContract : Contract HardwareSysMsg HardwareSysMsg where
  pre := fun m => match m with
    | .req_3_11_6_s1 i => Hardware_pre_3_11_6_s1 i
    | .req_3_8_1_s1 i => Hardware_pre_3_8_1_s1 i
    | .req_3_8_3_s1 i => Hardware_pre_3_8_3_s1 i
    | _ => True
  post := fun m m' => match m with
    | .req_3_11_6_s1 i => ∃ o, m' = .res_3_11_6_s1 o ∧ Hardware_post_3_11_6_s1 i o
    | .req_3_8_1_s1 i => ∃ o, m' = .res_3_8_1_s1 o ∧ Hardware_post_3_8_1_s1 i o
    | .req_3_8_3_s1 i => ∃ o, m' = .res_3_8_3_s1 o ∧ Hardware_post_3_8_3_s1 i o
    | _ => m' = m

theorem trace_pre_Hardware_3_11_6_s1 : ∀ i : L0_3_11_6_s1.Input, L0_3_11_6_s1.Spec.pre i → Hardware_pre_3_11_6_s1 i := by
  intros
  first
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; done)
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; omega)
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; decide)
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; grind)
  | (unfold Hardware_pre_3_11_6_s1 Hardware_post_3_11_6_s1 at *; simp_all; done)
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1])

theorem trace_post_Hardware_3_11_6_s1 : ∀ (i : L0_3_11_6_s1.Input) (o : L0_3_11_6_s1.Output), L0_3_11_6_s1.Spec.pre i → Hardware_post_3_11_6_s1 i o → L0_3_11_6_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; done)
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; omega)
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; decide)
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; grind)
  | (unfold Hardware_pre_3_11_6_s1 Hardware_post_3_11_6_s1 at *; simp_all; done)
  | (simp_all [Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, L0_3_11_6_s1.Spec, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1])

theorem trace_pre_Hardware_3_8_1_s1 : ∀ i : L0_3_8_1_s1.Input, L0_3_8_1_s1.Spec.pre i → Hardware_pre_3_8_1_s1 i := by
  intros
  first
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; done)
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; omega)
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; decide)
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; grind)
  | (unfold Hardware_pre_3_8_1_s1 Hardware_post_3_8_1_s1 at *; simp_all; done)
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1])

theorem trace_post_Hardware_3_8_1_s1 : ∀ (i : L0_3_8_1_s1.Input) (o : L0_3_8_1_s1.Output), L0_3_8_1_s1.Spec.pre i → Hardware_post_3_8_1_s1 i o → L0_3_8_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; done)
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; omega)
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; decide)
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1]; grind)
  | (unfold Hardware_pre_3_8_1_s1 Hardware_post_3_8_1_s1 at *; simp_all; done)
  | (simp_all [Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1, L0_3_8_1_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1])

theorem trace_pre_Hardware_3_8_3_s1 : ∀ i : L0_3_8_3_s1.Input, L0_3_8_3_s1.Spec.pre i → Hardware_pre_3_8_3_s1 i := by
  intros
  first
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1]; done)
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1]; omega)
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1]; decide)
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1]; grind)
  | (unfold Hardware_pre_3_8_3_s1 Hardware_post_3_8_3_s1 at *; simp_all; done)
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1])

theorem trace_post_Hardware_3_8_3_s1 : ∀ (i : L0_3_8_3_s1.Input) (o : L0_3_8_3_s1.Output), L0_3_8_3_s1.Spec.pre i → Hardware_post_3_8_3_s1 i o → L0_3_8_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1]; done)
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1]; omega)
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1]; decide)
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1]; grind)
  | (unfold Hardware_pre_3_8_3_s1 Hardware_post_3_8_3_s1 at *; simp_all; done)
  | (simp_all [Hardware_pre_3_8_3_s1, Hardware_post_3_8_3_s1, L0_3_8_3_s1.Spec, Hardware_pre_3_11_6_s1, Hardware_post_3_11_6_s1, Hardware_pre_3_8_1_s1, Hardware_post_3_8_1_s1])

theorem po2_HardwareSys : Contract.Refines (HardwareContract) HardwareSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_3_11_6_s1 i => exact trace_pre_Hardware_3_11_6_s1 i h
    | res_3_11_6_s1 o => cases h
    | req_3_8_1_s1 i => exact trace_pre_Hardware_3_8_1_s1 i h
    | res_3_8_1_s1 o => cases h
    | req_3_8_3_s1 i => exact trace_pre_Hardware_3_8_3_s1 i h
    | res_3_8_3_s1 o => cases h
  · intro m z hpre h1
    cases m with
    | req_3_11_6_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Hardware_3_11_6_s1 i o hpre h1⟩
    | res_3_11_6_s1 o => cases hpre
    | req_3_8_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Hardware_3_8_1_s1 i o hpre h1⟩
    | res_3_8_1_s1 o => cases hpre
    | req_3_8_3_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Hardware_3_8_3_s1 i o hpre h1⟩
    | res_3_8_3_s1 o => cases hpre

theorem system_sound_HardwareSys {f : HardwareSysMsg → HardwareSysMsg}
    (hf : HardwareContract.Satisfies f) : HardwareSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_HardwareSys hf
