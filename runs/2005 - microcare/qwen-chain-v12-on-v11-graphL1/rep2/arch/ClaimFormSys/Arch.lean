import ContractForge
open ContractForge

-- L1 architecture of ClaimFormSys (generated; statements by the harness)

-- locked context sha be7d56bed68c; chain: ClaimForm

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_1_i7
-- 1./I7
structure Input where
  voucherId : Nat
  validityDate : String
  isAuthorized : Bool
  deriving DecidableEq, Repr

structure Output where
  voucherId : Nat
  validityDate : String
  isAuthorized : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isAuthorized
  post := fun i o => o.voucherId = i.voucherId ∧
                     (o.validityDate = i.validityDate ↔ i.isAuthorized) ∧
                     o.isAuthorized = i.isAuthorized
end L0_1_i7

namespace L0_2_1_1_i9
-- 2.1.1/I9
structure ClaimForm where
  formNumber : String
  patientName : String
  amount : Nat
  deriving DecidableEq, Repr

structure Input where
  forms : List ClaimForm
  deriving DecidableEq, Repr

structure Output where
  validatedForms : List ClaimForm
  rejectedForms : List ClaimForm
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.forms.Nodup
  post := fun i o => 
    o.validatedForms.length + o.rejectedForms.length = i.forms.length ∧
    ∀ f ∈ i.forms, f ∈ o.validatedForms ∨ f ∈ o.rejectedForms ∧
    (f ∈ o.validatedForms ↔ f.amount ≤ 1000) ∧
    (f ∈ o.rejectedForms ↔ f.amount > 1000) ∧
    o.validatedForms = i.forms.filter (fun f => f.amount ≤ 1000) ∧
    o.rejectedForms = i.forms.filter (fun f => f.amount > 1000)
end L0_2_1_1_i9

namespace L0_3_i5
-- 3./I5
structure ClaimForm where
  formNumber : Nat
  date       : String
  deriving DecidableEq, Repr

structure Input where
  forms : List ClaimForm
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.forms.Nodup
  post := fun i o => (o.accepted = true ↔ i.forms.length > 0) ∧
                     (o.accepted = false → o.message = "No claim forms to process.")
end L0_3_i5

namespace L0_design_constraints_i1
-- Design Constraints/I1
structure Input where
  creator : String
  authorized : Bool
  deriving DecidableEq, Repr

structure Output where
  created : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorized
  post := fun i o => o.created = i.authorized
end L0_design_constraints_i1

namespace L0_design_constraints_s19
-- Design Constraints/S19
structure PaymentRecord where
  voucherId : Nat
  amount    : Nat
  deriving DecidableEq, Repr

structure Report where
  footer : PaymentRecord
  deriving DecidableEq, Repr

structure Input where
  previousPayments : List PaymentRecord
  deriving DecidableEq, Repr

structure Output where
  footer : PaymentRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.previousPayments.Nodup ∧ (i.previousPayments.map (·.amount)).sum ≠ 0
  post := fun i o => o.footer = { voucherId := 0, amount := (i.previousPayments.map (·.amount)).sum }
end L0_design_constraints_s19

/-- Messages of ClaimFormSys: a request to and a response from each operation. -/
inductive ClaimFormSysMsg where
  | req_1_i7 (i : L0_1_i7.Input)
  | res_1_i7 (o : L0_1_i7.Output)
  | req_2_1_1_i9 (i : L0_2_1_1_i9.Input)
  | res_2_1_1_i9 (o : L0_2_1_1_i9.Output)
  | req_3_i5 (i : L0_3_i5.Input)
  | res_3_i5 (o : L0_3_i5.Output)
  | req_design_constraints_i1 (i : L0_design_constraints_i1.Input)
  | res_design_constraints_i1 (o : L0_design_constraints_i1.Output)
  | req_design_constraints_s19 (i : L0_design_constraints_s19.Input)
  | res_design_constraints_s19 (o : L0_design_constraints_s19.Output)

/-- The system spec of ClaimFormSys: every L0 spec of the group, one case per operation. -/
def ClaimFormSysSystemSpec : Contract ClaimFormSysMsg ClaimFormSysMsg where
  pre := fun m => match m with
    | .req_1_i7 i => L0_1_i7.Spec.pre i
    | .req_2_1_1_i9 i => L0_2_1_1_i9.Spec.pre i
    | .req_3_i5 i => L0_3_i5.Spec.pre i
    | .req_design_constraints_i1 i => L0_design_constraints_i1.Spec.pre i
    | .req_design_constraints_s19 i => L0_design_constraints_s19.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_1_i7 i => ∃ o, m' = .res_1_i7 o ∧ L0_1_i7.Spec.post i o
    | .req_2_1_1_i9 i => ∃ o, m' = .res_2_1_1_i9 o ∧ L0_2_1_1_i9.Spec.post i o
    | .req_3_i5 i => ∃ o, m' = .res_3_i5 o ∧ L0_3_i5.Spec.post i o
    | .req_design_constraints_i1 i => ∃ o, m' = .res_design_constraints_i1 o ∧ L0_design_constraints_i1.Spec.post i o
    | .req_design_constraints_s19 i => ∃ o, m' = .res_design_constraints_s19 o ∧ L0_design_constraints_s19.Spec.post i o
    | _ => False

-- ===== component ClaimForm =====

def ClaimForm_pre_1_i7 (i : L0_1_i7.Input) : Prop := i.isAuthorized
def ClaimForm_post_1_i7 (i : L0_1_i7.Input) (o : L0_1_i7.Output) : Prop := 
  o.voucherId = i.voucherId ∧ 
  (o.validityDate = i.validityDate ↔ i.isAuthorized) ∧ 
  o.isAuthorized = i.isAuthorized

def ClaimForm_pre_2_1_1_i9 (i : L0_2_1_1_i9.Input) : Prop := i.forms.Nodup
def ClaimForm_post_2_1_1_i9 (i : L0_2_1_1_i9.Input) (o : L0_2_1_1_i9.Output) : Prop := 
  o.validatedForms.length + o.rejectedForms.length = i.forms.length ∧
  ∀ f ∈ i.forms, f ∈ o.validatedForms ∨ f ∈ o.rejectedForms ∧
  (f ∈ o.validatedForms ↔ f.amount ≤ 1000) ∧
  (f ∈ o.rejectedForms ↔ f.amount > 1000) ∧
  o.validatedForms = i.forms.filter (fun f => f.amount ≤ 1000) ∧
  o.rejectedForms = i.forms.filter (fun f => f.amount > 1000)

def ClaimForm_pre_3_i5 (i : L0_3_i5.Input) : Prop := i.forms.Nodup
def ClaimForm_post_3_i5 (i : L0_3_i5.Input) (o : L0_3_i5.Output) : Prop := 
  (o.accepted = true ↔ i.forms.length > 0) ∧
  (o.accepted = false → o.message = "No claim forms to process.")

def ClaimForm_pre_design_constraints_i1 (i : L0_design_constraints_i1.Input) : Prop := i.authorized
def ClaimForm_post_design_constraints_i1 (i : L0_design_constraints_i1.Input) (o : L0_design_constraints_i1.Output) : Prop := o.created = i.authorized

def ClaimForm_pre_design_constraints_s19 (i : L0_design_constraints_s19.Input) : Prop := i.previousPayments.Nodup ∧ (i.previousPayments.map (·.amount)).sum ≠ 0
def ClaimForm_post_design_constraints_s19 (i : L0_design_constraints_s19.Input) (o : L0_design_constraints_s19.Output) : Prop := o.footer = { voucherId := 0, amount := (i.previousPayments.map (·.amount)).sum }

/-- Component ClaimForm: owns 1./I7, 2.1.1/I9, 3./I5, Design Constraints/I1, Design Constraints/S19. -/
def ClaimFormContract : Contract ClaimFormSysMsg ClaimFormSysMsg where
  pre := fun m => match m with
    | .req_1_i7 i => ClaimForm_pre_1_i7 i
    | .req_2_1_1_i9 i => ClaimForm_pre_2_1_1_i9 i
    | .req_3_i5 i => ClaimForm_pre_3_i5 i
    | .req_design_constraints_i1 i => ClaimForm_pre_design_constraints_i1 i
    | .req_design_constraints_s19 i => ClaimForm_pre_design_constraints_s19 i
    | _ => True
  post := fun m m' => match m with
    | .req_1_i7 i => ∃ o, m' = .res_1_i7 o ∧ ClaimForm_post_1_i7 i o
    | .req_2_1_1_i9 i => ∃ o, m' = .res_2_1_1_i9 o ∧ ClaimForm_post_2_1_1_i9 i o
    | .req_3_i5 i => ∃ o, m' = .res_3_i5 o ∧ ClaimForm_post_3_i5 i o
    | .req_design_constraints_i1 i => ∃ o, m' = .res_design_constraints_i1 o ∧ ClaimForm_post_design_constraints_i1 i o
    | .req_design_constraints_s19 i => ∃ o, m' = .res_design_constraints_s19 o ∧ ClaimForm_post_design_constraints_s19 i o
    | _ => m' = m

theorem trace_pre_ClaimForm_1_i7 : ∀ i : L0_1_i7.Input, L0_1_i7.Spec.pre i → ClaimForm_pre_1_i7 i := by
  intros
  first
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; done)
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; omega)
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; decide)
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; grind)
  | (unfold ClaimForm_pre_1_i7 ClaimForm_post_1_i7 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19])

theorem trace_post_ClaimForm_1_i7 : ∀ (i : L0_1_i7.Input) (o : L0_1_i7.Output), L0_1_i7.Spec.pre i → ClaimForm_post_1_i7 i o → L0_1_i7.Spec.post i o := by
  intros
  first
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; done)
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; omega)
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; decide)
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; grind)
  | (unfold ClaimForm_pre_1_i7 ClaimForm_post_1_i7 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_1_i7, ClaimForm_post_1_i7, L0_1_i7.Spec, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19])

theorem trace_pre_ClaimForm_2_1_1_i9 : ∀ i : L0_2_1_1_i9.Input, L0_2_1_1_i9.Spec.pre i → ClaimForm_pre_2_1_1_i9 i := by
  intros
  first
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; done)
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; omega)
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; decide)
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; grind)
  | (unfold ClaimForm_pre_2_1_1_i9 ClaimForm_post_2_1_1_i9 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19])

theorem trace_post_ClaimForm_2_1_1_i9 : ∀ (i : L0_2_1_1_i9.Input) (o : L0_2_1_1_i9.Output), L0_2_1_1_i9.Spec.pre i → ClaimForm_post_2_1_1_i9 i o → L0_2_1_1_i9.Spec.post i o := by
  intros
  first
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; done)
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; omega)
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; decide)
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; grind)
  | (unfold ClaimForm_pre_2_1_1_i9 ClaimForm_post_2_1_1_i9 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, L0_2_1_1_i9.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19])

theorem trace_pre_ClaimForm_3_i5 : ∀ i : L0_3_i5.Input, L0_3_i5.Spec.pre i → ClaimForm_pre_3_i5 i := by
  intros
  first
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; done)
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; omega)
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; decide)
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; grind)
  | (unfold ClaimForm_pre_3_i5 ClaimForm_post_3_i5 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19])

theorem trace_post_ClaimForm_3_i5 : ∀ (i : L0_3_i5.Input) (o : L0_3_i5.Output), L0_3_i5.Spec.pre i → ClaimForm_post_3_i5 i o → L0_3_i5.Spec.post i o := by
  intros
  first
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; done)
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; omega)
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; decide)
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; grind)
  | (unfold ClaimForm_pre_3_i5 ClaimForm_post_3_i5 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_3_i5, ClaimForm_post_3_i5, L0_3_i5.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19])

theorem trace_pre_ClaimForm_design_constraints_i1 : ∀ i : L0_design_constraints_i1.Input, L0_design_constraints_i1.Spec.pre i → ClaimForm_pre_design_constraints_i1 i := by
  intros
  first
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; done)
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; omega)
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; decide)
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; grind)
  | (unfold ClaimForm_pre_design_constraints_i1 ClaimForm_post_design_constraints_i1 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19])

theorem trace_post_ClaimForm_design_constraints_i1 : ∀ (i : L0_design_constraints_i1.Input) (o : L0_design_constraints_i1.Output), L0_design_constraints_i1.Spec.pre i → ClaimForm_post_design_constraints_i1 i o → L0_design_constraints_i1.Spec.post i o := by
  intros
  first
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; done)
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; omega)
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; decide)
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19]; grind)
  | (unfold ClaimForm_pre_design_constraints_i1 ClaimForm_post_design_constraints_i1 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1, L0_design_constraints_i1.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19])

theorem trace_pre_ClaimForm_design_constraints_s19 : ∀ i : L0_design_constraints_s19.Input, L0_design_constraints_s19.Spec.pre i → ClaimForm_pre_design_constraints_s19 i := by
  intros
  first
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1]; done)
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1]; omega)
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1]; decide)
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1]; grind)
  | (unfold ClaimForm_pre_design_constraints_s19 ClaimForm_post_design_constraints_s19 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1])

theorem trace_post_ClaimForm_design_constraints_s19 : ∀ (i : L0_design_constraints_s19.Input) (o : L0_design_constraints_s19.Output), L0_design_constraints_s19.Spec.pre i → ClaimForm_post_design_constraints_s19 i o → L0_design_constraints_s19.Spec.post i o := by
  intros
  first
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1]; done)
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1]; omega)
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1]; decide)
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1]; grind)
  | (unfold ClaimForm_pre_design_constraints_s19 ClaimForm_post_design_constraints_s19 at *; simp_all; done)
  | (simp_all [ClaimForm_pre_design_constraints_s19, ClaimForm_post_design_constraints_s19, L0_design_constraints_s19.Spec, ClaimForm_pre_1_i7, ClaimForm_post_1_i7, ClaimForm_pre_2_1_1_i9, ClaimForm_post_2_1_1_i9, ClaimForm_pre_3_i5, ClaimForm_post_3_i5, ClaimForm_pre_design_constraints_i1, ClaimForm_post_design_constraints_i1])

theorem po2_ClaimFormSys : Contract.Refines (ClaimFormContract) ClaimFormSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_1_i7 i => exact trace_pre_ClaimForm_1_i7 i h
    | res_1_i7 o => cases h
    | req_2_1_1_i9 i => exact trace_pre_ClaimForm_2_1_1_i9 i h
    | res_2_1_1_i9 o => cases h
    | req_3_i5 i => exact trace_pre_ClaimForm_3_i5 i h
    | res_3_i5 o => cases h
    | req_design_constraints_i1 i => exact trace_pre_ClaimForm_design_constraints_i1 i h
    | res_design_constraints_i1 o => cases h
    | req_design_constraints_s19 i => exact trace_pre_ClaimForm_design_constraints_s19 i h
    | res_design_constraints_s19 o => cases h
  · intro m z hpre h1
    cases m with
    | req_1_i7 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ClaimForm_1_i7 i o hpre h1⟩
    | res_1_i7 o => cases hpre
    | req_2_1_1_i9 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ClaimForm_2_1_1_i9 i o hpre h1⟩
    | res_2_1_1_i9 o => cases hpre
    | req_3_i5 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ClaimForm_3_i5 i o hpre h1⟩
    | res_3_i5 o => cases hpre
    | req_design_constraints_i1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ClaimForm_design_constraints_i1 i o hpre h1⟩
    | res_design_constraints_i1 o => cases hpre
    | req_design_constraints_s19 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_ClaimForm_design_constraints_s19 i o hpre h1⟩
    | res_design_constraints_s19 o => cases hpre

theorem system_sound_ClaimFormSys {f : ClaimFormSysMsg → ClaimFormSysMsg}
    (hf : ClaimFormContract.Satisfies f) : ClaimFormSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_ClaimFormSys hf
