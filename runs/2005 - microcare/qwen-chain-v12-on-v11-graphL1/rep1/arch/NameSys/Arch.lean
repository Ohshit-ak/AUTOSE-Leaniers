import ContractForge
open ContractForge

-- L1 architecture of NameSys (generated; statements by the harness)

-- locked context sha 3f6089614671; chain: Name

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_design_constraints_s3_2
-- Design Constraints/S3#2
structure Input where
  names : List String
  deriving DecidableEq, Repr

structure Output where
  warnings : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.names.Nodup
  post := fun i o => o.warnings.length ≤ i.names.length ∧
                     (∀ w ∈ o.warnings, ∃ n ∈ i.names, w = "Duplicate name: " ++ n)
end L0_design_constraints_s3_2

namespace L0_design_constraints_s5
-- Design Constraints/S5
structure Name where
  value : String
  deriving DecidableEq, Repr

structure Input where
  names : List Name
  deriving DecidableEq, Repr

structure Output where
  warning : Bool
  newNames : List Name
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.names.Nodup
  post := fun i o => o.warning = true ↔
    ∃ n1 ∈ i.names, ∃ n2 ∈ i.names, n1 ≠ n2 ∧ n1.value = n2.value ∧
    o.newNames = i.names.filter (fun n => n.value ≠ n1.value ∧ n.value ≠ n2.value)
end L0_design_constraints_s5

/-- Messages of NameSys: a request to and a response from each operation. -/
inductive NameSysMsg where
  | req_design_constraints_s3_2 (i : L0_design_constraints_s3_2.Input)
  | res_design_constraints_s3_2 (o : L0_design_constraints_s3_2.Output)
  | req_design_constraints_s5 (i : L0_design_constraints_s5.Input)
  | res_design_constraints_s5 (o : L0_design_constraints_s5.Output)

/-- The system spec of NameSys: every L0 spec of the group, one case per operation. -/
def NameSysSystemSpec : Contract NameSysMsg NameSysMsg where
  pre := fun m => match m with
    | .req_design_constraints_s3_2 i => L0_design_constraints_s3_2.Spec.pre i
    | .req_design_constraints_s5 i => L0_design_constraints_s5.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_design_constraints_s3_2 i => ∃ o, m' = .res_design_constraints_s3_2 o ∧ L0_design_constraints_s3_2.Spec.post i o
    | .req_design_constraints_s5 i => ∃ o, m' = .res_design_constraints_s5 o ∧ L0_design_constraints_s5.Spec.post i o
    | _ => False

-- ===== component Name =====

def Name_pre_design_constraints_s3_2 (i : L0_design_constraints_s3_2.Input) : Prop := i.names.Nodup
def Name_post_design_constraints_s3_2 (i : L0_design_constraints_s3_2.Input) (o : L0_design_constraints_s3_2.Output) : Prop := o.warnings.length ≤ i.names.length ∧ (∀ w ∈ o.warnings, ∃ n ∈ i.names, w = "Duplicate name: " ++ n)

def Name_pre_design_constraints_s5 (i : L0_design_constraints_s5.Input) : Prop := i.names.Nodup
def Name_post_design_constraints_s5 (i : L0_design_constraints_s5.Input) (o : L0_design_constraints_s5.Output) : Prop := 
  o.warning = true ↔
  ∃ n1 ∈ i.names, ∃ n2 ∈ i.names, n1 ≠ n2 ∧ n1.value = n2.value ∧
  o.newNames = i.names.filter (fun n => n.value ≠ n1.value ∧ n.value ≠ n2.value)

/-- Component Name: owns Design Constraints/S3#2, Design Constraints/S5. -/
def NameContract : Contract NameSysMsg NameSysMsg where
  pre := fun m => match m with
    | .req_design_constraints_s3_2 i => Name_pre_design_constraints_s3_2 i
    | .req_design_constraints_s5 i => Name_pre_design_constraints_s5 i
    | _ => True
  post := fun m m' => match m with
    | .req_design_constraints_s3_2 i => ∃ o, m' = .res_design_constraints_s3_2 o ∧ Name_post_design_constraints_s3_2 i o
    | .req_design_constraints_s5 i => ∃ o, m' = .res_design_constraints_s5 o ∧ Name_post_design_constraints_s5 i o
    | _ => m' = m

theorem trace_pre_Name_design_constraints_s3_2 : ∀ i : L0_design_constraints_s3_2.Input, L0_design_constraints_s3_2.Spec.pre i → Name_pre_design_constraints_s3_2 i := by
  intros
  first
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5]; done)
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5]; omega)
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5]; decide)
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5]; grind)
  | (unfold Name_pre_design_constraints_s3_2 Name_post_design_constraints_s3_2 at *; simp_all; done)
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5])

theorem trace_post_Name_design_constraints_s3_2 : ∀ (i : L0_design_constraints_s3_2.Input) (o : L0_design_constraints_s3_2.Output), L0_design_constraints_s3_2.Spec.pre i → Name_post_design_constraints_s3_2 i o → L0_design_constraints_s3_2.Spec.post i o := by
  intros
  first
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5]; done)
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5]; omega)
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5]; decide)
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5]; grind)
  | (unfold Name_pre_design_constraints_s3_2 Name_post_design_constraints_s3_2 at *; simp_all; done)
  | (simp_all [Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2, L0_design_constraints_s3_2.Spec, Name_pre_design_constraints_s5, Name_post_design_constraints_s5])

theorem trace_pre_Name_design_constraints_s5 : ∀ i : L0_design_constraints_s5.Input, L0_design_constraints_s5.Spec.pre i → Name_pre_design_constraints_s5 i := by
  intros
  first
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2]; done)
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2]; omega)
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2]; decide)
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2]; grind)
  | (unfold Name_pre_design_constraints_s5 Name_post_design_constraints_s5 at *; simp_all; done)
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2])

theorem trace_post_Name_design_constraints_s5 : ∀ (i : L0_design_constraints_s5.Input) (o : L0_design_constraints_s5.Output), L0_design_constraints_s5.Spec.pre i → Name_post_design_constraints_s5 i o → L0_design_constraints_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2]; done)
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2]; omega)
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2]; decide)
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2]; grind)
  | (unfold Name_pre_design_constraints_s5 Name_post_design_constraints_s5 at *; simp_all; done)
  | (simp_all [Name_pre_design_constraints_s5, Name_post_design_constraints_s5, L0_design_constraints_s5.Spec, Name_pre_design_constraints_s3_2, Name_post_design_constraints_s3_2])

theorem po2_NameSys : Contract.Refines (NameContract) NameSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_design_constraints_s3_2 i => exact trace_pre_Name_design_constraints_s3_2 i h
    | res_design_constraints_s3_2 o => cases h
    | req_design_constraints_s5 i => exact trace_pre_Name_design_constraints_s5 i h
    | res_design_constraints_s5 o => cases h
  · intro m z hpre h1
    cases m with
    | req_design_constraints_s3_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Name_design_constraints_s3_2 i o hpre h1⟩
    | res_design_constraints_s3_2 o => cases hpre
    | req_design_constraints_s5 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Name_design_constraints_s5 i o hpre h1⟩
    | res_design_constraints_s5 o => cases hpre

theorem system_sound_NameSys {f : NameSysMsg → NameSysMsg}
    (hf : NameContract.Satisfies f) : NameSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_NameSys hf
