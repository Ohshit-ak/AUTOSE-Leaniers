import ContractForge
open ContractForge

-- L1 architecture of MsisdnSys (generated; statements by the harness)

-- locked context sha bdbc69dc3c5b; chain: Msisdn

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_9_2_6_s1
-- 9.2.6/S1
structure RoutingEntry where
  coachFunctionNumber : String
  msisdnNumbers       : List String
  deriving DecidableEq, Repr

structure Input where
  routingDatabase : List RoutingEntry
  coachFunctionNumber : String
  msisdnNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  routingDatabase : List RoutingEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.coachFunctionNumber ≠ ""
  post := fun i o => o.routingDatabase.Nodup ∧
                     (∃ entry ∈ o.routingDatabase, entry.coachFunctionNumber = i.coachFunctionNumber ∧
                      entry.msisdnNumbers = i.msisdnNumbers)
end L0_9_2_6_s1

namespace L0_9_2_8_s1
-- 9.2.8/S1
structure FunctionalNumber where
  team : String
  member : Nat
  deriving DecidableEq, Repr

structure MSISDN where
  number : String
  deriving DecidableEq, Repr

structure Input where
  routingDatabase : List FunctionalNumber
  msisdnNumbers   : List MSISDN
  deriving DecidableEq, Repr

structure Output where
  routingDatabase : List FunctionalNumber
  msisdnNumbers   : List MSISDN
  deriving DecidableEq, Repr

-- A helper function to check if a team is one of the allowed teams
def isAllowedTeam (team : String) : Bool :=
  team ∈ ["Shunting", "Maintenance", "Train Controller"]

def Spec : Contract Input Output where
  pre  := fun i => i.routingDatabase.all (fun fn => isAllowedTeam fn.team)
  post := fun i o =>
    o.routingDatabase = i.routingDatabase.filter (fun fn => isAllowedTeam fn.team) ∧
    o.msisdnNumbers = i.msisdnNumbers
end L0_9_2_8_s1

/-- Messages of MsisdnSys: a request to and a response from each operation. -/
inductive MsisdnSysMsg where
  | req_9_2_6_s1 (i : L0_9_2_6_s1.Input)
  | res_9_2_6_s1 (o : L0_9_2_6_s1.Output)
  | req_9_2_8_s1 (i : L0_9_2_8_s1.Input)
  | res_9_2_8_s1 (o : L0_9_2_8_s1.Output)

/-- The system spec of MsisdnSys: every L0 spec of the group, one case per operation. -/
def MsisdnSysSystemSpec : Contract MsisdnSysMsg MsisdnSysMsg where
  pre := fun m => match m with
    | .req_9_2_6_s1 i => L0_9_2_6_s1.Spec.pre i
    | .req_9_2_8_s1 i => L0_9_2_8_s1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_9_2_6_s1 i => ∃ o, m' = .res_9_2_6_s1 o ∧ L0_9_2_6_s1.Spec.post i o
    | .req_9_2_8_s1 i => ∃ o, m' = .res_9_2_8_s1 o ∧ L0_9_2_8_s1.Spec.post i o
    | _ => False

-- ===== component Msisdn =====

def Msisdn_pre_9_2_6_s1 (i : L0_9_2_6_s1.Input) : Prop := i.coachFunctionNumber ≠ ""
def Msisdn_post_9_2_6_s1 (i : L0_9_2_6_s1.Input) (o : L0_9_2_6_s1.Output) : Prop := 
  o.routingDatabase.Nodup ∧ 
  (∃ entry ∈ o.routingDatabase, entry.coachFunctionNumber = i.coachFunctionNumber ∧ 
   entry.msisdnNumbers = i.msisdnNumbers)

def Msisdn_pre_9_2_8_s1 (i : L0_9_2_8_s1.Input) : Prop := 
  i.routingDatabase.all (fun fn => L0_9_2_8_s1.isAllowedTeam fn.team)

def Msisdn_post_9_2_8_s1 (i : L0_9_2_8_s1.Input) (o : L0_9_2_8_s1.Output) : Prop := 
  o.routingDatabase = i.routingDatabase.filter (fun fn => L0_9_2_8_s1.isAllowedTeam fn.team) ∧
  o.msisdnNumbers = i.msisdnNumbers

/-- Component Msisdn: owns 9.2.6/S1, 9.2.8/S1. -/
def MsisdnContract : Contract MsisdnSysMsg MsisdnSysMsg where
  pre := fun m => match m with
    | .req_9_2_6_s1 i => Msisdn_pre_9_2_6_s1 i
    | .req_9_2_8_s1 i => Msisdn_pre_9_2_8_s1 i
    | _ => True
  post := fun m m' => match m with
    | .req_9_2_6_s1 i => ∃ o, m' = .res_9_2_6_s1 o ∧ Msisdn_post_9_2_6_s1 i o
    | .req_9_2_8_s1 i => ∃ o, m' = .res_9_2_8_s1 o ∧ Msisdn_post_9_2_8_s1 i o
    | _ => m' = m

theorem trace_pre_Msisdn_9_2_6_s1 : ∀ i : L0_9_2_6_s1.Input, L0_9_2_6_s1.Spec.pre i → Msisdn_pre_9_2_6_s1 i := by
  intros
  first
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1]; done)
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1]; omega)
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1]; decide)
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1]; grind)
  | (unfold Msisdn_pre_9_2_6_s1 Msisdn_post_9_2_6_s1 at *; simp_all; done)
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1])

theorem trace_post_Msisdn_9_2_6_s1 : ∀ (i : L0_9_2_6_s1.Input) (o : L0_9_2_6_s1.Output), L0_9_2_6_s1.Spec.pre i → Msisdn_post_9_2_6_s1 i o → L0_9_2_6_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1]; done)
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1]; omega)
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1]; decide)
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1]; grind)
  | (unfold Msisdn_pre_9_2_6_s1 Msisdn_post_9_2_6_s1 at *; simp_all; done)
  | (simp_all [Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_6_s1.Spec, Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1])

theorem trace_pre_Msisdn_9_2_8_s1 : ∀ i : L0_9_2_8_s1.Input, L0_9_2_8_s1.Spec.pre i → Msisdn_pre_9_2_8_s1 i := by
  intros
  first
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam]; done)
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam]; omega)
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam]; decide)
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam]; grind)
  | (unfold Msisdn_pre_9_2_8_s1 Msisdn_post_9_2_8_s1 at *; simp_all; done)
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam])

theorem trace_post_Msisdn_9_2_8_s1 : ∀ (i : L0_9_2_8_s1.Input) (o : L0_9_2_8_s1.Output), L0_9_2_8_s1.Spec.pre i → Msisdn_post_9_2_8_s1 i o → L0_9_2_8_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam]; done)
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam]; omega)
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam]; decide)
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam]; grind)
  | (unfold Msisdn_pre_9_2_8_s1 Msisdn_post_9_2_8_s1 at *; simp_all; done)
  | (simp_all [Msisdn_pre_9_2_8_s1, Msisdn_post_9_2_8_s1, L0_9_2_8_s1.Spec, Msisdn_pre_9_2_6_s1, Msisdn_post_9_2_6_s1, L0_9_2_8_s1.isAllowedTeam])

theorem po2_MsisdnSys : Contract.Refines (MsisdnContract) MsisdnSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_9_2_6_s1 i => exact trace_pre_Msisdn_9_2_6_s1 i h
    | res_9_2_6_s1 o => cases h
    | req_9_2_8_s1 i => exact trace_pre_Msisdn_9_2_8_s1 i h
    | res_9_2_8_s1 o => cases h
  · intro m z hpre h1
    cases m with
    | req_9_2_6_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Msisdn_9_2_6_s1 i o hpre h1⟩
    | res_9_2_6_s1 o => cases hpre
    | req_9_2_8_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Msisdn_9_2_8_s1 i o hpre h1⟩
    | res_9_2_8_s1 o => cases hpre

theorem system_sound_MsisdnSys {f : MsisdnSysMsg → MsisdnSysMsg}
    (hf : MsisdnContract.Satisfies f) : MsisdnSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_MsisdnSys hf
