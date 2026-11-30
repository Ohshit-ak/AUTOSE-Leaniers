import ContractForge
open ContractForge

-- L1 architecture of FunctionSys (generated; statements by the harness)

-- locked context sha 290ae9860c15; chain: Function

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_9_2_2_2
-- 9.2.2.2
structure Function where
  number : Nat
  name   : String
  deriving DecidableEq, Repr

structure Input where
  functions : List Function
  deriving DecidableEq, Repr

structure Output where
  functions : List Function
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functions.Nodup ∧ i.functions.all (fun f => 0 < f.number)
  post := fun i o => o.functions = i.functions.filter (fun f => 0 < f.number)
end L0_9_2_2_2

namespace L0_9_2_3_2
-- 9.2.3.2
structure Input where
  functionName : String
  number       : Nat
  deriving DecidableEq, Repr

structure Output where
  functionNumber : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionName ≠ ""
  post := fun i o => o.functionNumber = i.number ∧
                     (o.functionNumber = i.number ↔ i.functionName ≠ "")
end L0_9_2_3_2

/-- Messages of FunctionSys: a request to and a response from each operation. -/
inductive FunctionSysMsg where
  | req_9_2_2_2 (i : L0_9_2_2_2.Input)
  | res_9_2_2_2 (o : L0_9_2_2_2.Output)
  | req_9_2_3_2 (i : L0_9_2_3_2.Input)
  | res_9_2_3_2 (o : L0_9_2_3_2.Output)

/-- The system spec of FunctionSys: every L0 spec of the group, one case per operation. -/
def FunctionSysSystemSpec : Contract FunctionSysMsg FunctionSysMsg where
  pre := fun m => match m with
    | .req_9_2_2_2 i => L0_9_2_2_2.Spec.pre i
    | .req_9_2_3_2 i => L0_9_2_3_2.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_9_2_2_2 i => ∃ o, m' = .res_9_2_2_2 o ∧ L0_9_2_2_2.Spec.post i o
    | .req_9_2_3_2 i => ∃ o, m' = .res_9_2_3_2 o ∧ L0_9_2_3_2.Spec.post i o
    | _ => False

-- ===== component Function =====

def Function_pre_9_2_2_2 (i : L0_9_2_2_2.Input) : Prop := i.functions.Nodup ∧ i.functions.all (fun f => 0 < f.number)
def Function_post_9_2_2_2 (i : L0_9_2_2_2.Input) (o : L0_9_2_2_2.Output) : Prop := o.functions = i.functions.filter (fun f => 0 < f.number)

def Function_pre_9_2_3_2 (i : L0_9_2_3_2.Input) : Prop := i.functionName ≠ ""
def Function_post_9_2_3_2 (i : L0_9_2_3_2.Input) (o : L0_9_2_3_2.Output) : Prop := 
  o.functionNumber = i.number ∧ (o.functionNumber = i.number ↔ i.functionName ≠ "")

/-- Component Function: owns 9.2.2.2, 9.2.3.2. -/
def FunctionContract : Contract FunctionSysMsg FunctionSysMsg where
  pre := fun m => match m with
    | .req_9_2_2_2 i => Function_pre_9_2_2_2 i
    | .req_9_2_3_2 i => Function_pre_9_2_3_2 i
    | _ => True
  post := fun m m' => match m with
    | .req_9_2_2_2 i => ∃ o, m' = .res_9_2_2_2 o ∧ Function_post_9_2_2_2 i o
    | .req_9_2_3_2 i => ∃ o, m' = .res_9_2_3_2 o ∧ Function_post_9_2_3_2 i o
    | _ => m' = m

theorem trace_pre_Function_9_2_2_2 : ∀ i : L0_9_2_2_2.Input, L0_9_2_2_2.Spec.pre i → Function_pre_9_2_2_2 i := by
  intros
  first
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2]; done)
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2]; omega)
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2]; decide)
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2]; grind)
  | (unfold Function_pre_9_2_2_2 Function_post_9_2_2_2 at *; simp_all; done)
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2])

theorem trace_post_Function_9_2_2_2 : ∀ (i : L0_9_2_2_2.Input) (o : L0_9_2_2_2.Output), L0_9_2_2_2.Spec.pre i → Function_post_9_2_2_2 i o → L0_9_2_2_2.Spec.post i o := by
  intros
  first
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2]; done)
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2]; omega)
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2]; decide)
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2]; grind)
  | (unfold Function_pre_9_2_2_2 Function_post_9_2_2_2 at *; simp_all; done)
  | (simp_all [Function_pre_9_2_2_2, Function_post_9_2_2_2, L0_9_2_2_2.Spec, Function_pre_9_2_3_2, Function_post_9_2_3_2])

theorem trace_pre_Function_9_2_3_2 : ∀ i : L0_9_2_3_2.Input, L0_9_2_3_2.Spec.pre i → Function_pre_9_2_3_2 i := by
  intros
  first
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2]; done)
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2]; omega)
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2]; decide)
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2]; grind)
  | (unfold Function_pre_9_2_3_2 Function_post_9_2_3_2 at *; simp_all; done)
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2])

theorem trace_post_Function_9_2_3_2 : ∀ (i : L0_9_2_3_2.Input) (o : L0_9_2_3_2.Output), L0_9_2_3_2.Spec.pre i → Function_post_9_2_3_2 i o → L0_9_2_3_2.Spec.post i o := by
  intros
  first
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2]; done)
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2]; omega)
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2]; decide)
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2]; grind)
  | (unfold Function_pre_9_2_3_2 Function_post_9_2_3_2 at *; simp_all; done)
  | (simp_all [Function_pre_9_2_3_2, Function_post_9_2_3_2, L0_9_2_3_2.Spec, Function_pre_9_2_2_2, Function_post_9_2_2_2])

theorem po2_FunctionSys : Contract.Refines (FunctionContract) FunctionSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_9_2_2_2 i => exact trace_pre_Function_9_2_2_2 i h
    | res_9_2_2_2 o => cases h
    | req_9_2_3_2 i => exact trace_pre_Function_9_2_3_2 i h
    | res_9_2_3_2 o => cases h
  · intro m z hpre h1
    cases m with
    | req_9_2_2_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Function_9_2_2_2 i o hpre h1⟩
    | res_9_2_2_2 o => cases hpre
    | req_9_2_3_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Function_9_2_3_2 i o hpre h1⟩
    | res_9_2_3_2 o => cases hpre

theorem system_sound_FunctionSys {f : FunctionSysMsg → FunctionSysMsg}
    (hf : FunctionContract.Satisfies f) : FunctionSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_FunctionSys hf
