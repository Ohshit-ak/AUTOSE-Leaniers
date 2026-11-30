import ContractForge
open ContractForge

-- L1 architecture of IndividualUserSys (generated; statements by the harness)

-- locked context sha d1d18182b85c; chain: IndividualUser

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_design_constraints_i2_9
-- Design Constraints/I2#9
structure UserGroup where
  name : String
  deriving DecidableEq, Repr

structure IndividualUser where
  groupName : String
  userName  : String
  password  : String
  verifyPassword : String
  deriving DecidableEq, Repr

structure Input where
  userGroups : List UserGroup
  individualUser : IndividualUser
  deriving DecidableEq, Repr

structure Output where
  created : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.individualUser.groupName ∈ i.userGroups.map (·.name)
  post := fun i o =>
    (o.created = true ↔
      i.individualUser.groupName ∈ i.userGroups.map (·.name) ∧
      i.individualUser.password = i.individualUser.verifyPassword)
end L0_design_constraints_i2_9

namespace L0_design_constraints_i3_9
-- Design Constraints/I3#9
structure Input where
  password  : String
  verifyPassword : String
  deriving DecidableEq, Repr

structure Output where
  saved : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.saved = true ↔ i.password = i.verifyPassword
end L0_design_constraints_i3_9

namespace L0_design_constraints_i4_8
-- Design Constraints/I4#8
structure UserGroup where
  name : String
  deriving DecidableEq, Repr

structure IndividualUser where
  name : String
  deriving DecidableEq, Repr

structure Input where
  userGroups : List UserGroup
  individualUsers : List IndividualUser
  newGroupName : String
  newUserName : String
  deriving DecidableEq, Repr

structure Output where
  newGroupCreated : Bool
  newUserNameValid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o =>
    (o.newGroupCreated = false ↔ ∃ g ∈ i.userGroups, g.name = i.newGroupName) ∧
    (o.newUserNameValid = false ↔ ∃ u ∈ i.individualUsers, u.name = i.newUserName)
end L0_design_constraints_i4_8

/-- Messages of IndividualUserSys: a request to and a response from each operation. -/
inductive IndividualUserSysMsg where
  | req_design_constraints_i2_9 (i : L0_design_constraints_i2_9.Input)
  | res_design_constraints_i2_9 (o : L0_design_constraints_i2_9.Output)
  | req_design_constraints_i3_9 (i : L0_design_constraints_i3_9.Input)
  | res_design_constraints_i3_9 (o : L0_design_constraints_i3_9.Output)
  | req_design_constraints_i4_8 (i : L0_design_constraints_i4_8.Input)
  | res_design_constraints_i4_8 (o : L0_design_constraints_i4_8.Output)

/-- The system spec of IndividualUserSys: every L0 spec of the group, one case per operation. -/
def IndividualUserSysSystemSpec : Contract IndividualUserSysMsg IndividualUserSysMsg where
  pre := fun m => match m with
    | .req_design_constraints_i2_9 i => L0_design_constraints_i2_9.Spec.pre i
    | .req_design_constraints_i3_9 i => L0_design_constraints_i3_9.Spec.pre i
    | .req_design_constraints_i4_8 i => L0_design_constraints_i4_8.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_design_constraints_i2_9 i => ∃ o, m' = .res_design_constraints_i2_9 o ∧ L0_design_constraints_i2_9.Spec.post i o
    | .req_design_constraints_i3_9 i => ∃ o, m' = .res_design_constraints_i3_9 o ∧ L0_design_constraints_i3_9.Spec.post i o
    | .req_design_constraints_i4_8 i => ∃ o, m' = .res_design_constraints_i4_8 o ∧ L0_design_constraints_i4_8.Spec.post i o
    | _ => False

-- ===== component IndividualUser =====

def IndividualUser_pre_design_constraints_i2_9 (i : L0_design_constraints_i2_9.Input) : Prop := 
  i.individualUser.groupName ∈ i.userGroups.map (·.name)

def IndividualUser_post_design_constraints_i2_9 (i : L0_design_constraints_i2_9.Input) (o : L0_design_constraints_i2_9.Output) : Prop := 
  (o.created = true ↔ 
    i.individualUser.groupName ∈ i.userGroups.map (·.name) ∧ 
    i.individualUser.password = i.individualUser.verifyPassword)

def IndividualUser_pre_design_constraints_i3_9 (i : L0_design_constraints_i3_9.Input) : Prop := True
def IndividualUser_post_design_constraints_i3_9 (i : L0_design_constraints_i3_9.Input) (o : L0_design_constraints_i3_9.Output) : Prop := o.saved = true ↔ i.password = i.verifyPassword

def IndividualUser_pre_design_constraints_i4_8 (i : L0_design_constraints_i4_8.Input) : Prop := true
def IndividualUser_post_design_constraints_i4_8 (i : L0_design_constraints_i4_8.Input) (o : L0_design_constraints_i4_8.Output) : Prop := 
  (o.newGroupCreated = false ↔ ∃ g ∈ i.userGroups, g.name = i.newGroupName) ∧
  (o.newUserNameValid = false ↔ ∃ u ∈ i.individualUsers, u.name = i.newUserName)

/-- Component IndividualUser: owns Design Constraints/I2#9, Design Constraints/I3#9, Design Constraints/I4#8. -/
def IndividualUserContract : Contract IndividualUserSysMsg IndividualUserSysMsg where
  pre := fun m => match m with
    | .req_design_constraints_i2_9 i => IndividualUser_pre_design_constraints_i2_9 i
    | .req_design_constraints_i3_9 i => IndividualUser_pre_design_constraints_i3_9 i
    | .req_design_constraints_i4_8 i => IndividualUser_pre_design_constraints_i4_8 i
    | _ => True
  post := fun m m' => match m with
    | .req_design_constraints_i2_9 i => ∃ o, m' = .res_design_constraints_i2_9 o ∧ IndividualUser_post_design_constraints_i2_9 i o
    | .req_design_constraints_i3_9 i => ∃ o, m' = .res_design_constraints_i3_9 o ∧ IndividualUser_post_design_constraints_i3_9 i o
    | .req_design_constraints_i4_8 i => ∃ o, m' = .res_design_constraints_i4_8 o ∧ IndividualUser_post_design_constraints_i4_8 i o
    | _ => m' = m

theorem trace_pre_IndividualUser_design_constraints_i2_9 : ∀ i : L0_design_constraints_i2_9.Input, L0_design_constraints_i2_9.Spec.pre i → IndividualUser_pre_design_constraints_i2_9 i := by
  intros
  first
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; done)
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; omega)
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; decide)
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; grind)
  | (unfold IndividualUser_pre_design_constraints_i2_9 IndividualUser_post_design_constraints_i2_9 at *; simp_all; done)
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8])

theorem trace_post_IndividualUser_design_constraints_i2_9 : ∀ (i : L0_design_constraints_i2_9.Input) (o : L0_design_constraints_i2_9.Output), L0_design_constraints_i2_9.Spec.pre i → IndividualUser_post_design_constraints_i2_9 i o → L0_design_constraints_i2_9.Spec.post i o := by
  intros
  first
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; done)
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; omega)
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; decide)
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; grind)
  | (unfold IndividualUser_pre_design_constraints_i2_9 IndividualUser_post_design_constraints_i2_9 at *; simp_all; done)
  | (simp_all [IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, L0_design_constraints_i2_9.Spec, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8])

theorem trace_pre_IndividualUser_design_constraints_i3_9 : ∀ i : L0_design_constraints_i3_9.Input, L0_design_constraints_i3_9.Spec.pre i → IndividualUser_pre_design_constraints_i3_9 i := by
  intros
  first
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; done)
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; omega)
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; decide)
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; grind)
  | (unfold IndividualUser_pre_design_constraints_i3_9 IndividualUser_post_design_constraints_i3_9 at *; simp_all; done)
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8])

theorem trace_post_IndividualUser_design_constraints_i3_9 : ∀ (i : L0_design_constraints_i3_9.Input) (o : L0_design_constraints_i3_9.Output), L0_design_constraints_i3_9.Spec.pre i → IndividualUser_post_design_constraints_i3_9 i o → L0_design_constraints_i3_9.Spec.post i o := by
  intros
  first
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; done)
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; omega)
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; decide)
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8]; grind)
  | (unfold IndividualUser_pre_design_constraints_i3_9 IndividualUser_post_design_constraints_i3_9 at *; simp_all; done)
  | (simp_all [IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9, L0_design_constraints_i3_9.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8])

theorem trace_pre_IndividualUser_design_constraints_i4_8 : ∀ i : L0_design_constraints_i4_8.Input, L0_design_constraints_i4_8.Spec.pre i → IndividualUser_pre_design_constraints_i4_8 i := by
  intros
  first
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9]; done)
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9]; omega)
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9]; decide)
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9]; grind)
  | (unfold IndividualUser_pre_design_constraints_i4_8 IndividualUser_post_design_constraints_i4_8 at *; simp_all; done)
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9])

theorem trace_post_IndividualUser_design_constraints_i4_8 : ∀ (i : L0_design_constraints_i4_8.Input) (o : L0_design_constraints_i4_8.Output), L0_design_constraints_i4_8.Spec.pre i → IndividualUser_post_design_constraints_i4_8 i o → L0_design_constraints_i4_8.Spec.post i o := by
  intros
  first
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9]; done)
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9]; omega)
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9]; decide)
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9]; grind)
  | (unfold IndividualUser_pre_design_constraints_i4_8 IndividualUser_post_design_constraints_i4_8 at *; simp_all; done)
  | (simp_all [IndividualUser_pre_design_constraints_i4_8, IndividualUser_post_design_constraints_i4_8, L0_design_constraints_i4_8.Spec, IndividualUser_pre_design_constraints_i2_9, IndividualUser_post_design_constraints_i2_9, IndividualUser_pre_design_constraints_i3_9, IndividualUser_post_design_constraints_i3_9])

theorem po2_IndividualUserSys : Contract.Refines (IndividualUserContract) IndividualUserSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_design_constraints_i2_9 i => exact trace_pre_IndividualUser_design_constraints_i2_9 i h
    | res_design_constraints_i2_9 o => cases h
    | req_design_constraints_i3_9 i => exact trace_pre_IndividualUser_design_constraints_i3_9 i h
    | res_design_constraints_i3_9 o => cases h
    | req_design_constraints_i4_8 i => exact trace_pre_IndividualUser_design_constraints_i4_8 i h
    | res_design_constraints_i4_8 o => cases h
  · intro m z hpre h1
    cases m with
    | req_design_constraints_i2_9 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_IndividualUser_design_constraints_i2_9 i o hpre h1⟩
    | res_design_constraints_i2_9 o => cases hpre
    | req_design_constraints_i3_9 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_IndividualUser_design_constraints_i3_9 i o hpre h1⟩
    | res_design_constraints_i3_9 o => cases hpre
    | req_design_constraints_i4_8 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_IndividualUser_design_constraints_i4_8 i o hpre h1⟩
    | res_design_constraints_i4_8 o => cases hpre

theorem system_sound_IndividualUserSys {f : IndividualUserSysMsg → IndividualUserSysMsg}
    (hf : IndividualUserContract.Satisfies f) : IndividualUserSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_IndividualUserSys hf
