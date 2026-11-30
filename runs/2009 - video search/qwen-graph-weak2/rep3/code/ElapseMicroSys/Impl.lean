import ContractForge
open ContractForge

-- L1 architecture of ElapseMicroSys (generated; statements by the harness)

-- locked context sha 20bf5d19628f; chain: ElapseMicro

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_req_1_3
-- REQ-1#3
structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.elapsedMicros ≤ 5000000 ∧
                     (o.elapsedMicros = i.elapsedMicros ∨
                      i.elapsedMicros = 0 ∧ o.elapsedMicros ≤ 5000000)
end L0_req_1_3

namespace L0_req_2_3
-- REQ-2#3
structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.elapsedMicros < 1000000 ∧
                     (o.elapsedMicros = i.elapsedMicros + 1000000 ∨
                      o.elapsedMicros = 0)
end L0_req_2_3

namespace L0_req_3_3
-- REQ-3#3
structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.elapsedMicros < 10000000
  post := fun i o => o.elapsedMicros = i.elapsedMicros + 1000000
end L0_req_3_3

namespace L0_req_5_3
-- REQ-5#3
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros < 100000
end L0_req_5_3

/-- Messages of ElapseMicroSys: a request to and a response from each operation. -/
inductive ElapseMicroSysMsg where
  | req_req_1_3 (i : L0_req_1_3.Input)
  | res_req_1_3 (o : L0_req_1_3.Output)
  | req_req_2_3 (i : L0_req_2_3.Input)
  | res_req_2_3 (o : L0_req_2_3.Output)
  | req_req_3_3 (i : L0_req_3_3.Input)
  | res_req_3_3 (o : L0_req_3_3.Output)
  | req_req_5_3 (i : L0_req_5_3.Input)
  | res_req_5_3 (o : L0_req_5_3.Output)

/-- The system spec of ElapseMicroSys: every L0 spec of the group, one case per operation. -/
def ElapseMicroSysSystemSpec : Contract ElapseMicroSysMsg ElapseMicroSysMsg where
  pre := fun m => match m with
    | .req_req_1_3 i => L0_req_1_3.Spec.pre i
    | .req_req_2_3 i => L0_req_2_3.Spec.pre i
    | .req_req_3_3 i => L0_req_3_3.Spec.pre i
    | .req_req_5_3 i => L0_req_5_3.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_req_1_3 i => ∃ o, m' = .res_req_1_3 o ∧ L0_req_1_3.Spec.post i o
    | .req_req_2_3 i => ∃ o, m' = .res_req_2_3 o ∧ L0_req_2_3.Spec.post i o
    | .req_req_3_3 i => ∃ o, m' = .res_req_3_3 o ∧ L0_req_3_3.Spec.post i o
    | .req_req_5_3 i => ∃ o, m' = .res_req_5_3 o ∧ L0_req_5_3.Spec.post i o
    | _ => False

-- ===== component ElapseMicro =====

def ElapseMicro_pre_req_1_3 (i : L0_req_1_3.Input) : Prop := True
def ElapseMicro_post_req_1_3 (i : L0_req_1_3.Input) (o : L0_req_1_3.Output) : Prop :=
  o.elapsedMicros ≤ 5000000 ∧
  (o.elapsedMicros = i.elapsedMicros ∨
   i.elapsedMicros = 0 ∧ o.elapsedMicros ≤ 5000000)

def ElapseMicro_pre_req_2_3 (i : L0_req_2_3.Input) : Prop := True
def ElapseMicro_post_req_2_3 (i : L0_req_2_3.Input) (o : L0_req_2_3.Output) : Prop :=
  o.elapsedMicros < 1000000 ∧
  (o.elapsedMicros = i.elapsedMicros + 1000000 ∨
   o.elapsedMicros = 0)

def ElapseMicro_pre_req_3_3 (i : L0_req_3_3.Input) : Prop := i.elapsedMicros < 10000000
def ElapseMicro_post_req_3_3 (i : L0_req_3_3.Input) (o : L0_req_3_3.Output) : Prop := o.elapsedMicros = i.elapsedMicros + 1000000

def ElapseMicro_pre_req_5_3 (i : L0_req_5_3.Input) : Prop := True
def ElapseMicro_post_req_5_3 (i : L0_req_5_3.Input) (o : L0_req_5_3.Output) : Prop := o.elapsedMicros < 100000

/-- Component ElapseMicro: owns REQ-1#3, REQ-2#3, REQ-3#3, REQ-5#3. -/
def ElapseMicroContract : Contract ElapseMicroSysMsg ElapseMicroSysMsg where
  pre := fun m => match m with
    | .req_req_1_3 i => ElapseMicro_pre_req_1_3 i
    | .req_req_2_3 i => ElapseMicro_pre_req_2_3 i
    | .req_req_3_3 i => ElapseMicro_pre_req_3_3 i
    | .req_req_5_3 i => ElapseMicro_pre_req_5_3 i
    | _ => True
  post := fun m m' => match m with
    | .req_req_1_3 i => ∃ o, m' = .res_req_1_3 o ∧ ElapseMicro_post_req_1_3 i o
    | .req_req_2_3 i => ∃ o, m' = .res_req_2_3 o ∧ ElapseMicro_post_req_2_3 i o
    | .req_req_3_3 i => ∃ o, m' = .res_req_3_3 o ∧ ElapseMicro_post_req_3_3 i o
    | .req_req_5_3 i => ∃ o, m' = .res_req_5_3 o ∧ ElapseMicro_post_req_5_3 i o
    | _ => m' = m

theorem trace_pre_ElapseMicro_req_1_3 : ∀ i : L0_req_1_3.Input, L0_req_1_3.Spec.pre i → ElapseMicro_pre_req_1_3 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; done)
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; omega)
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; decide)
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; grind)
  | (unfold ElapseMicro_pre_req_1_3 ElapseMicro_post_req_1_3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3])

theorem trace_post_ElapseMicro_req_1_3 : ∀ (i : L0_req_1_3.Input) (o : L0_req_1_3.Output), L0_req_1_3.Spec.pre i → ElapseMicro_post_req_1_3 i o → L0_req_1_3.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; done)
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; omega)
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; decide)
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; grind)
  | (unfold ElapseMicro_pre_req_1_3 ElapseMicro_post_req_1_3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, L0_req_1_3.Spec, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3])

theorem trace_pre_ElapseMicro_req_2_3 : ∀ i : L0_req_2_3.Input, L0_req_2_3.Spec.pre i → ElapseMicro_pre_req_2_3 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; done)
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; omega)
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; decide)
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; grind)
  | (unfold ElapseMicro_pre_req_2_3 ElapseMicro_post_req_2_3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3])

theorem trace_post_ElapseMicro_req_2_3 : ∀ (i : L0_req_2_3.Input) (o : L0_req_2_3.Output), L0_req_2_3.Spec.pre i → ElapseMicro_post_req_2_3 i o → L0_req_2_3.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; done)
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; omega)
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; decide)
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; grind)
  | (unfold ElapseMicro_pre_req_2_3 ElapseMicro_post_req_2_3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, L0_req_2_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3])

theorem trace_pre_ElapseMicro_req_3_3 : ∀ i : L0_req_3_3.Input, L0_req_3_3.Spec.pre i → ElapseMicro_pre_req_3_3 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; done)
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; omega)
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; decide)
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; grind)
  | (unfold ElapseMicro_pre_req_3_3 ElapseMicro_post_req_3_3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3])

theorem trace_post_ElapseMicro_req_3_3 : ∀ (i : L0_req_3_3.Input) (o : L0_req_3_3.Output), L0_req_3_3.Spec.pre i → ElapseMicro_post_req_3_3 i o → L0_req_3_3.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; done)
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; omega)
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; decide)
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3]; grind)
  | (unfold ElapseMicro_pre_req_3_3 ElapseMicro_post_req_3_3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3, L0_req_3_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3])

theorem trace_pre_ElapseMicro_req_5_3 : ∀ i : L0_req_5_3.Input, L0_req_5_3.Spec.pre i → ElapseMicro_pre_req_5_3 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3]; done)
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3]; omega)
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3]; decide)
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3]; grind)
  | (unfold ElapseMicro_pre_req_5_3 ElapseMicro_post_req_5_3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3])

theorem trace_post_ElapseMicro_req_5_3 : ∀ (i : L0_req_5_3.Input) (o : L0_req_5_3.Output), L0_req_5_3.Spec.pre i → ElapseMicro_post_req_5_3 i o → L0_req_5_3.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3]; done)
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3]; omega)
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3]; decide)
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3]; grind)
  | (unfold ElapseMicro_pre_req_5_3 ElapseMicro_post_req_5_3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_req_5_3, ElapseMicro_post_req_5_3, L0_req_5_3.Spec, ElapseMicro_pre_req_1_3, ElapseMicro_post_req_1_3, ElapseMicro_pre_req_2_3, ElapseMicro_post_req_2_3, ElapseMicro_pre_req_3_3, ElapseMicro_post_req_3_3])

theorem po2_ElapseMicroSys : Contract.Refines (ElapseMicroContract) ElapseMicroSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_req_1_3 i => exact trace_pre_ElapseMicro_req_1_3 i h
    | res_req_1_3 o => cases h
    | req_req_2_3 i => exact trace_pre_ElapseMicro_req_2_3 i h
    | res_req_2_3 o => cases h
    | req_req_3_3 i => exact trace_pre_ElapseMicro_req_3_3 i h
    | res_req_3_3 o => cases h
    | req_req_5_3 i => exact trace_pre_ElapseMicro_req_5_3 i h
    | res_req_5_3 o => cases h
  · intro m z hpre h1
    cases m with
    | req_req_1_3 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_req_1_3 i o hpre h1⟩
    | res_req_1_3 o => cases hpre
    | req_req_2_3 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_req_2_3 i o hpre h1⟩
    | res_req_2_3 o => cases hpre
    | req_req_3_3 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_req_3_3 i o hpre h1⟩
    | res_req_3_3 o => cases hpre
    | req_req_5_3 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_req_5_3 i o hpre h1⟩
    | res_req_5_3 o => cases hpre

theorem system_sound_ElapseMicroSys {f : ElapseMicroSysMsg → ElapseMicroSysMsg}
    (hf : ElapseMicroContract.Satisfies f) : ElapseMicroSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_ElapseMicroSys hf

def ElapseMicroSysSystemImpl : ElapseMicroSysMsg → ElapseMicroSysMsg := ElapseMicroImpl

theorem system_sound_ElapseMicroSys_inst : ElapseMicroSysSystemSpec.Satisfies ElapseMicroSysSystemImpl :=
  system_sound_ElapseMicroSys ElapseMicroImpl_ok
