import ContractForge
open ContractForge

-- L1 architecture of TrainSys (generated; statements by the harness)

-- locked context sha d0b39fff1fb6; chain: Train

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_13_5_8_s1
-- 13.5.8/S1
structure Input where
  cabRadioConnected : Bool
  trainBorneRecorderConnected : Bool
  confirmationDetails : String
  deriving DecidableEq, Repr

structure Output where
  trainBorneRecorderConnected : Bool
  confirmationDetails : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabRadioConnected = true
  post := fun i o => (o.trainBorneRecorderConnected = true ↔ i.trainBorneRecorderConnected = true) ∧
                     (o.confirmationDetails = i.confirmationDetails ↔ i.trainBorneRecorderConnected = true)
end L0_13_5_8_s1

namespace L0_5_6_1_s1
-- 5.6.1/S1
structure Input where
  subAddress : String
  onTrainUsers : List String
  deriving DecidableEq, Repr

structure Output where
  routedTo : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subAddress ≠ "" ∧ i.onTrainUsers.Nodup
  post := fun i o => 
    (∃ u ∈ i.onTrainUsers, o.routedTo = u ↔ i.subAddress = u) ∧
    (o.routedTo = "" ↔ ¬ ∃ u ∈ i.onTrainUsers, i.subAddress = u)
end L0_5_6_1_s1

namespace L0_9_2_1_s1
-- 9.2.1/S1
structure TrainNumber where
  value : String
  deriving DecidableEq, Repr

structure Input where
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

structure Output where
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.trainNumbers.Nodup ∧
                     (∀ tn ∈ i.trainNumbers, tn ∈ o.trainNumbers)
end L0_9_2_1_s1

/-- Messages of TrainSys: a request to and a response from each operation. -/
inductive TrainSysMsg where
  | req_13_5_8_s1 (i : L0_13_5_8_s1.Input)
  | res_13_5_8_s1 (o : L0_13_5_8_s1.Output)
  | req_5_6_1_s1 (i : L0_5_6_1_s1.Input)
  | res_5_6_1_s1 (o : L0_5_6_1_s1.Output)
  | req_9_2_1_s1 (i : L0_9_2_1_s1.Input)
  | res_9_2_1_s1 (o : L0_9_2_1_s1.Output)

/-- The system spec of TrainSys: every L0 spec of the group, one case per operation. -/
def TrainSysSystemSpec : Contract TrainSysMsg TrainSysMsg where
  pre := fun m => match m with
    | .req_13_5_8_s1 i => L0_13_5_8_s1.Spec.pre i
    | .req_5_6_1_s1 i => L0_5_6_1_s1.Spec.pre i
    | .req_9_2_1_s1 i => L0_9_2_1_s1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_13_5_8_s1 i => ∃ o, m' = .res_13_5_8_s1 o ∧ L0_13_5_8_s1.Spec.post i o
    | .req_5_6_1_s1 i => ∃ o, m' = .res_5_6_1_s1 o ∧ L0_5_6_1_s1.Spec.post i o
    | .req_9_2_1_s1 i => ∃ o, m' = .res_9_2_1_s1 o ∧ L0_9_2_1_s1.Spec.post i o
    | _ => False

-- ===== component Train =====

def Train_pre_13_5_8_s1 (i : L0_13_5_8_s1.Input) : Prop := i.cabRadioConnected = true
def Train_post_13_5_8_s1 (i : L0_13_5_8_s1.Input) (o : L0_13_5_8_s1.Output) : Prop := 
  (o.trainBorneRecorderConnected = true ↔ i.trainBorneRecorderConnected = true) ∧
  (o.confirmationDetails = i.confirmationDetails ↔ i.trainBorneRecorderConnected = true)

def Train_pre_5_6_1_s1 (i : L0_5_6_1_s1.Input) : Prop := i.subAddress ≠ "" ∧ i.onTrainUsers.Nodup
def Train_post_5_6_1_s1 (i : L0_5_6_1_s1.Input) (o : L0_5_6_1_s1.Output) : Prop := 
  (∃ u ∈ i.onTrainUsers, o.routedTo = u ↔ i.subAddress = u) ∧
  (o.routedTo = "" ↔ ¬ ∃ u ∈ i.onTrainUsers, i.subAddress = u)

def Train_pre_9_2_1_s1 (i : L0_9_2_1_s1.Input) : Prop := True
def Train_post_9_2_1_s1 (i : L0_9_2_1_s1.Input) (o : L0_9_2_1_s1.Output) : Prop := 
  o.trainNumbers.Nodup ∧ (∀ tn ∈ i.trainNumbers, tn ∈ o.trainNumbers)

/-- Component Train: owns 13.5.8/S1, 5.6.1/S1, 9.2.1/S1. -/
def TrainContract : Contract TrainSysMsg TrainSysMsg where
  pre := fun m => match m with
    | .req_13_5_8_s1 i => Train_pre_13_5_8_s1 i
    | .req_5_6_1_s1 i => Train_pre_5_6_1_s1 i
    | .req_9_2_1_s1 i => Train_pre_9_2_1_s1 i
    | _ => True
  post := fun m m' => match m with
    | .req_13_5_8_s1 i => ∃ o, m' = .res_13_5_8_s1 o ∧ Train_post_13_5_8_s1 i o
    | .req_5_6_1_s1 i => ∃ o, m' = .res_5_6_1_s1 o ∧ Train_post_5_6_1_s1 i o
    | .req_9_2_1_s1 i => ∃ o, m' = .res_9_2_1_s1 o ∧ Train_post_9_2_1_s1 i o
    | _ => m' = m

theorem trace_pre_Train_13_5_8_s1 : ∀ i : L0_13_5_8_s1.Input, L0_13_5_8_s1.Spec.pre i → Train_pre_13_5_8_s1 i := by
  intros
  first
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; done)
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; omega)
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; decide)
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; grind)
  | (unfold Train_pre_13_5_8_s1 Train_post_13_5_8_s1 at *; simp_all; done)
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1])

theorem trace_post_Train_13_5_8_s1 : ∀ (i : L0_13_5_8_s1.Input) (o : L0_13_5_8_s1.Output), L0_13_5_8_s1.Spec.pre i → Train_post_13_5_8_s1 i o → L0_13_5_8_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; done)
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; omega)
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; decide)
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; grind)
  | (unfold Train_pre_13_5_8_s1 Train_post_13_5_8_s1 at *; simp_all; done)
  | (simp_all [Train_pre_13_5_8_s1, Train_post_13_5_8_s1, L0_13_5_8_s1.Spec, Train_pre_5_6_1_s1, Train_post_5_6_1_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1])

theorem trace_pre_Train_5_6_1_s1 : ∀ i : L0_5_6_1_s1.Input, L0_5_6_1_s1.Spec.pre i → Train_pre_5_6_1_s1 i := by
  intros
  first
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; done)
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; omega)
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; decide)
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; grind)
  | (unfold Train_pre_5_6_1_s1 Train_post_5_6_1_s1 at *; simp_all; done)
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1])

theorem trace_post_Train_5_6_1_s1 : ∀ (i : L0_5_6_1_s1.Input) (o : L0_5_6_1_s1.Output), L0_5_6_1_s1.Spec.pre i → Train_post_5_6_1_s1 i o → L0_5_6_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; done)
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; omega)
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; decide)
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1]; grind)
  | (unfold Train_pre_5_6_1_s1 Train_post_5_6_1_s1 at *; simp_all; done)
  | (simp_all [Train_pre_5_6_1_s1, Train_post_5_6_1_s1, L0_5_6_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_9_2_1_s1, Train_post_9_2_1_s1])

theorem trace_pre_Train_9_2_1_s1 : ∀ i : L0_9_2_1_s1.Input, L0_9_2_1_s1.Spec.pre i → Train_pre_9_2_1_s1 i := by
  intros
  first
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1]; done)
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1]; omega)
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1]; decide)
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1]; grind)
  | (unfold Train_pre_9_2_1_s1 Train_post_9_2_1_s1 at *; simp_all; done)
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1])

theorem trace_post_Train_9_2_1_s1 : ∀ (i : L0_9_2_1_s1.Input) (o : L0_9_2_1_s1.Output), L0_9_2_1_s1.Spec.pre i → Train_post_9_2_1_s1 i o → L0_9_2_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1]; done)
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1]; omega)
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1]; decide)
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1]; grind)
  | (unfold Train_pre_9_2_1_s1 Train_post_9_2_1_s1 at *; simp_all; done)
  | (simp_all [Train_pre_9_2_1_s1, Train_post_9_2_1_s1, L0_9_2_1_s1.Spec, Train_pre_13_5_8_s1, Train_post_13_5_8_s1, Train_pre_5_6_1_s1, Train_post_5_6_1_s1])

theorem po2_TrainSys : Contract.Refines (TrainContract) TrainSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_13_5_8_s1 i => exact trace_pre_Train_13_5_8_s1 i h
    | res_13_5_8_s1 o => cases h
    | req_5_6_1_s1 i => exact trace_pre_Train_5_6_1_s1 i h
    | res_5_6_1_s1 o => cases h
    | req_9_2_1_s1 i => exact trace_pre_Train_9_2_1_s1 i h
    | res_9_2_1_s1 o => cases h
  · intro m z hpre h1
    cases m with
    | req_13_5_8_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Train_13_5_8_s1 i o hpre h1⟩
    | res_13_5_8_s1 o => cases hpre
    | req_5_6_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Train_5_6_1_s1 i o hpre h1⟩
    | res_5_6_1_s1 o => cases hpre
    | req_9_2_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Train_9_2_1_s1 i o hpre h1⟩
    | res_9_2_1_s1 o => cases hpre

theorem system_sound_TrainSys {f : TrainSysMsg → TrainSysMsg}
    (hf : TrainContract.Satisfies f) : TrainSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_TrainSys hf
