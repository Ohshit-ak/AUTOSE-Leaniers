import ContractForge
open ContractForge

-- L1 architecture of TrainDatumSys (generated; statements by the harness)

-- locked context sha 5330796874c8; chain: Confirm → TrainDatum

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_4_1_2_10
-- 4.1.2.10
structure TrainData where
  id : Nat
  state : String
  deriving DecidableEq, Repr

structure DriverData where
  id : Nat
  state : String
  deriving DecidableEq, Repr

structure Input where
  trainData : Option TrainData
  driverData : Option DriverData
  tractionUnitOperative : Bool
  deriving DecidableEq, Repr

structure Output where
  trainData : Option TrainData
  driverData : Option DriverData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainData ≠ none ∧ i.driverData ≠ none
  post := fun i o => (o.trainData = i.trainData ∧ o.driverData = i.driverData ∧
                      (o.trainData = none ∨ o.driverData = none) ↔
                      ¬i.tractionUnitOperative) ∧
                     (o.trainData = i.trainData →
                      (o.trainData = none ∨ o.trainData ≠ none ∧ i.trainData = none) ∧
                      (o.trainData = none ∨ o.trainData ≠ none ∧ i.trainData ≠ none →
                      i.trainData.getD { id := 0, state := "" } = o.trainData.getD { id := 0, state := "" })) ∧
                     (o.driverData = i.driverData →
                      (o.driverData = none ∨ o.driverData ≠ none ∧ i.driverData = none) ∧
                      (o.driverData = none ∨ o.driverData ≠ none ∧ i.driverData ≠ none →
                      i.driverData.getD { id := 0, state := "" } = o.driverData.getD { id := 0, state := "" }))
end L0_4_1_2_10

namespace L0_4_1_3_4b
-- 4.1.3.4b
structure Input where
  driverConfirmed : Bool
  deriving DecidableEq, Repr

structure Output where
  transitionConfirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverConfirmed
  post := fun i o => o.transitionConfirmed = true
end L0_4_1_3_4b

namespace L0_4_9_10_5
-- 4.9.10.5
structure Input where
  trainData : String
  deriving DecidableEq, Repr

structure Output where
  trainData : String
  reversed  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainData ≠ ""
  post := fun i o => o.trainData = i.trainData ∧
                     o.reversed = true
end L0_4_9_10_5

namespace L0_4_9_5_1
-- 4.9.5.1
structure Input where
  integrityInfo : String
  sentToTrackside : Bool
  deriving DecidableEq, Repr

structure Output where
  sentToTrackside : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.integrityInfo ≠ ""
  post := fun i o => o.sentToTrackside = true ∧
                     (o.sentToTrackside = i.sentToTrackside → i.sentToTrackside = true)
end L0_4_9_5_1

namespace L0_4_9_9_1
-- 4.9.9.1
structure TrainData where
  speed   : Nat
  location: String
  deriving DecidableEq, Repr

structure Input where
  driverConfirmed : Bool
  enteringRBC     : Bool
  trainData       : TrainData
  deriving DecidableEq, Repr

structure Output where
  sentToTrackside : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverConfirmed ∨ i.enteringRBC
  post := fun i o => o.sentToTrackside ↔
    (i.driverConfirmed → i.trainData.speed ≤ 100) ∧
    (i.enteringRBC → i.trainData.location ≠ "outside RBC area")
end L0_4_9_9_1

namespace L0_4_9_9_2
-- 4.9.9.2
structure TrainData where
  runningNumber : String
  gauge         : Nat
  maxAxleLoad   : Nat
  airTight      : Bool
  elPowerType   : String
  intCategory   : String
  maxSpeed      : Nat
  length        : Nat
  deriving DecidableEq, Repr

structure Input where
  runningNumber : String
  gauge         : Nat
  maxAxleLoad   : Nat
  airTight      : Bool
  elPowerType   : String
  intCategory   : String
  maxSpeed      : Nat
  length        : Nat
  deriving DecidableEq, Repr

structure Output where
  runningNumber : String
  gauge         : Nat
  maxAxleLoad   : Nat
  airTight      : Bool
  elPowerType   : String
  intCategory   : String
  maxSpeed      : Nat
  length        : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.runningNumber = i.runningNumber ∧
                     o.gauge = i.gauge ∧
                     o.maxAxleLoad = i.maxAxleLoad ∧
                     o.airTight = i.airTight ∧
                     o.elPowerType = i.elPowerType ∧
                     o.intCategory = i.intCategory ∧
                     o.maxSpeed = i.maxSpeed ∧
                     o.length = i.length
end L0_4_9_9_2

/-- Messages of TrainDatumSys: a request to and a response from each operation. -/
inductive TrainDatumSysMsg where
  | req_4_1_2_10 (i : L0_4_1_2_10.Input)
  | res_4_1_2_10 (o : L0_4_1_2_10.Output)
  | req_4_1_3_4b (i : L0_4_1_3_4b.Input)
  | res_4_1_3_4b (o : L0_4_1_3_4b.Output)
  | req_4_9_10_5 (i : L0_4_9_10_5.Input)
  | res_4_9_10_5 (o : L0_4_9_10_5.Output)
  | req_4_9_5_1 (i : L0_4_9_5_1.Input)
  | res_4_9_5_1 (o : L0_4_9_5_1.Output)
  | req_4_9_9_1 (i : L0_4_9_9_1.Input)
  | res_4_9_9_1 (o : L0_4_9_9_1.Output)
  | req_4_9_9_2 (i : L0_4_9_9_2.Input)
  | res_4_9_9_2 (o : L0_4_9_9_2.Output)

/-- The system spec of TrainDatumSys: every L0 spec of the group, one case per operation. -/
def TrainDatumSysSystemSpec : Contract TrainDatumSysMsg TrainDatumSysMsg where
  pre := fun m => match m with
    | .req_4_1_2_10 i => L0_4_1_2_10.Spec.pre i
    | .req_4_1_3_4b i => L0_4_1_3_4b.Spec.pre i
    | .req_4_9_10_5 i => L0_4_9_10_5.Spec.pre i
    | .req_4_9_5_1 i => L0_4_9_5_1.Spec.pre i
    | .req_4_9_9_1 i => L0_4_9_9_1.Spec.pre i
    | .req_4_9_9_2 i => L0_4_9_9_2.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_4_1_2_10 i => ∃ o, m' = .res_4_1_2_10 o ∧ L0_4_1_2_10.Spec.post i o
    | .req_4_1_3_4b i => ∃ o, m' = .res_4_1_3_4b o ∧ L0_4_1_3_4b.Spec.post i o
    | .req_4_9_10_5 i => ∃ o, m' = .res_4_9_10_5 o ∧ L0_4_9_10_5.Spec.post i o
    | .req_4_9_5_1 i => ∃ o, m' = .res_4_9_5_1 o ∧ L0_4_9_5_1.Spec.post i o
    | .req_4_9_9_1 i => ∃ o, m' = .res_4_9_9_1 o ∧ L0_4_9_9_1.Spec.post i o
    | .req_4_9_9_2 i => ∃ o, m' = .res_4_9_9_2 o ∧ L0_4_9_9_2.Spec.post i o
    | _ => False

-- ===== component Confirm =====

def Confirm_pre_4_1_3_4b (i : L0_4_1_3_4b.Input) : Prop := i.driverConfirmed
def Confirm_post_4_1_3_4b (i : L0_4_1_3_4b.Input) (o : L0_4_1_3_4b.Output) : Prop := o.transitionConfirmed = true

def Confirm_pre_4_9_5_1 (i : L0_4_9_5_1.Input) : Prop := i.integrityInfo ≠ ""
def Confirm_post_4_9_5_1 (i : L0_4_9_5_1.Input) (o : L0_4_9_5_1.Output) : Prop := 
  o.sentToTrackside = true ∧ 
  (o.sentToTrackside = i.sentToTrackside → i.sentToTrackside = true)

def Confirm_pre_4_9_9_1 (i : L0_4_9_9_1.Input) : Prop := i.driverConfirmed ∨ i.enteringRBC
def Confirm_post_4_9_9_1 (i : L0_4_9_9_1.Input) (o : L0_4_9_9_1.Output) : Prop := 
  o.sentToTrackside ↔ 
    (i.driverConfirmed → i.trainData.speed ≤ 100) ∧ 
    (i.enteringRBC → i.trainData.location ≠ "outside RBC area")

/-- Component Confirm: owns 4.1.3.4b, 4.9.5.1, 4.9.9.1. -/
def ConfirmContract : Contract TrainDatumSysMsg TrainDatumSysMsg where
  pre := fun m => match m with
    | .req_4_1_2_10 i => L0_4_1_2_10.Spec.pre i
    | .req_4_1_3_4b i => Confirm_pre_4_1_3_4b i
    | .req_4_9_10_5 i => L0_4_9_10_5.Spec.pre i
    | .req_4_9_5_1 i => Confirm_pre_4_9_5_1 i
    | .req_4_9_9_1 i => Confirm_pre_4_9_9_1 i
    | .req_4_9_9_2 i => L0_4_9_9_2.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_4_1_3_4b i => ∃ o, m' = .res_4_1_3_4b o ∧ Confirm_post_4_1_3_4b i o
    | .req_4_9_5_1 i => ∃ o, m' = .res_4_9_5_1 o ∧ Confirm_post_4_9_5_1 i o
    | .req_4_9_9_1 i => ∃ o, m' = .res_4_9_9_1 o ∧ Confirm_post_4_9_9_1 i o
    | _ => m' = m

theorem trace_pre_Confirm_4_1_3_4b : ∀ i : L0_4_1_3_4b.Input, L0_4_1_3_4b.Spec.pre i → Confirm_pre_4_1_3_4b i := by
  intros
  first
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; done)
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; omega)
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; decide)
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; grind)
  | (unfold Confirm_pre_4_1_3_4b Confirm_post_4_1_3_4b at *; simp_all; done)
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1])

theorem trace_post_Confirm_4_1_3_4b : ∀ (i : L0_4_1_3_4b.Input) (o : L0_4_1_3_4b.Output), L0_4_1_3_4b.Spec.pre i → Confirm_post_4_1_3_4b i o → L0_4_1_3_4b.Spec.post i o := by
  intros
  first
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; done)
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; omega)
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; decide)
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; grind)
  | (unfold Confirm_pre_4_1_3_4b Confirm_post_4_1_3_4b at *; simp_all; done)
  | (simp_all [Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, L0_4_1_3_4b.Spec, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1])

theorem trace_pre_Confirm_4_9_5_1 : ∀ i : L0_4_9_5_1.Input, L0_4_9_5_1.Spec.pre i → Confirm_pre_4_9_5_1 i := by
  intros
  first
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; done)
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; omega)
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; decide)
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; grind)
  | (unfold Confirm_pre_4_9_5_1 Confirm_post_4_9_5_1 at *; simp_all; done)
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1])

theorem trace_post_Confirm_4_9_5_1 : ∀ (i : L0_4_9_5_1.Input) (o : L0_4_9_5_1.Output), L0_4_9_5_1.Spec.pre i → Confirm_post_4_9_5_1 i o → L0_4_9_5_1.Spec.post i o := by
  intros
  first
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; done)
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; omega)
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; decide)
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1]; grind)
  | (unfold Confirm_pre_4_9_5_1 Confirm_post_4_9_5_1 at *; simp_all; done)
  | (simp_all [Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1, L0_4_9_5_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1])

theorem trace_pre_Confirm_4_9_9_1 : ∀ i : L0_4_9_9_1.Input, L0_4_9_9_1.Spec.pre i → Confirm_pre_4_9_9_1 i := by
  intros
  first
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1]; done)
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1]; omega)
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1]; decide)
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1]; grind)
  | (unfold Confirm_pre_4_9_9_1 Confirm_post_4_9_9_1 at *; simp_all; done)
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1])

theorem trace_post_Confirm_4_9_9_1 : ∀ (i : L0_4_9_9_1.Input) (o : L0_4_9_9_1.Output), L0_4_9_9_1.Spec.pre i → Confirm_post_4_9_9_1 i o → L0_4_9_9_1.Spec.post i o := by
  intros
  first
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1]; done)
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1]; omega)
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1]; decide)
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1]; grind)
  | (unfold Confirm_pre_4_9_9_1 Confirm_post_4_9_9_1 at *; simp_all; done)
  | (simp_all [Confirm_pre_4_9_9_1, Confirm_post_4_9_9_1, L0_4_9_9_1.Spec, Confirm_pre_4_1_3_4b, Confirm_post_4_1_3_4b, Confirm_pre_4_9_5_1, Confirm_post_4_9_5_1])

-- ===== component TrainDatum =====

def TrainDatum_pre_4_1_2_10 (i : L0_4_1_2_10.Input) : Prop := i.trainData ≠ none ∧ i.driverData ≠ none
def TrainDatum_post_4_1_2_10 (i : L0_4_1_2_10.Input) (o : L0_4_1_2_10.Output) : Prop := 
  (o.trainData = i.trainData ∧ o.driverData = i.driverData ∧
   (o.trainData = none ∨ o.driverData = none) ↔
   ¬i.tractionUnitOperative) ∧
  (o.trainData = i.trainData →
   (o.trainData = none ∨ o.trainData ≠ none ∧ i.trainData = none) ∧
   (o.trainData = none ∨ o.trainData ≠ none ∧ i.trainData ≠ none →
   i.trainData.getD { id := 0, state := "" } = o.trainData.getD { id := 0, state := "" })) ∧
  (o.driverData = i.driverData →
   (o.driverData = none ∨ o.driverData ≠ none ∧ i.driverData = none) ∧
   (o.driverData = none ∨ o.driverData ≠ none ∧ i.driverData ≠ none →
   i.driverData.getD { id := 0, state := "" } = o.driverData.getD { id := 0, state := "" }))

def TrainDatum_pre_4_9_10_5 (i : L0_4_9_10_5.Input) : Prop := i.trainData ≠ ""
def TrainDatum_post_4_9_10_5 (i : L0_4_9_10_5.Input) (o : L0_4_9_10_5.Output) : Prop := o.trainData = i.trainData ∧ o.reversed = true

def TrainDatum_pre_4_9_9_2 (i : L0_4_9_9_2.Input) : Prop := True
def TrainDatum_post_4_9_9_2 (i : L0_4_9_9_2.Input) (o : L0_4_9_9_2.Output) : Prop := 
  o.runningNumber = i.runningNumber ∧
  o.gauge = i.gauge ∧
  o.maxAxleLoad = i.maxAxleLoad ∧
  o.airTight = i.airTight ∧
  o.elPowerType = i.elPowerType ∧
  o.intCategory = i.intCategory ∧
  o.maxSpeed = i.maxSpeed ∧
  o.length = i.length

/-- Component TrainDatum: owns 4.1.2.10, 4.9.10.5, 4.9.9.2. -/
def TrainDatumContract : Contract TrainDatumSysMsg TrainDatumSysMsg where
  pre := fun m => match m with
    | .req_4_1_2_10 i => TrainDatum_pre_4_1_2_10 i
    | .req_4_1_3_4b i => L0_4_1_3_4b.Spec.pre i
    | .req_4_9_10_5 i => TrainDatum_pre_4_9_10_5 i
    | .req_4_9_5_1 i => L0_4_9_5_1.Spec.pre i
    | .req_4_9_9_1 i => L0_4_9_9_1.Spec.pre i
    | .req_4_9_9_2 i => TrainDatum_pre_4_9_9_2 i
    | _ => True
  post := fun m m' => match m with
    | .req_4_1_2_10 i => ∃ o, m' = .res_4_1_2_10 o ∧ TrainDatum_post_4_1_2_10 i o
    | .req_4_9_10_5 i => ∃ o, m' = .res_4_9_10_5 o ∧ TrainDatum_post_4_9_10_5 i o
    | .req_4_9_9_2 i => ∃ o, m' = .res_4_9_9_2 o ∧ TrainDatum_post_4_9_9_2 i o
    | _ => m' = m

theorem trace_pre_TrainDatum_4_1_2_10 : ∀ i : L0_4_1_2_10.Input, L0_4_1_2_10.Spec.pre i → TrainDatum_pre_4_1_2_10 i := by
  intros
  first
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; done)
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; omega)
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; decide)
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; grind)
  | (unfold TrainDatum_pre_4_1_2_10 TrainDatum_post_4_1_2_10 at *; simp_all; done)
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2])

theorem trace_post_TrainDatum_4_1_2_10 : ∀ (i : L0_4_1_2_10.Input) (o : L0_4_1_2_10.Output), L0_4_1_2_10.Spec.pre i → TrainDatum_post_4_1_2_10 i o → L0_4_1_2_10.Spec.post i o := by
  intros
  first
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; done)
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; omega)
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; decide)
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; grind)
  | (unfold TrainDatum_pre_4_1_2_10 TrainDatum_post_4_1_2_10 at *; simp_all; done)
  | (simp_all [TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, L0_4_1_2_10.Spec, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2])

theorem trace_pre_TrainDatum_4_9_10_5 : ∀ i : L0_4_9_10_5.Input, L0_4_9_10_5.Spec.pre i → TrainDatum_pre_4_9_10_5 i := by
  intros
  first
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; done)
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; omega)
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; decide)
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; grind)
  | (unfold TrainDatum_pre_4_9_10_5 TrainDatum_post_4_9_10_5 at *; simp_all; done)
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2])

theorem trace_post_TrainDatum_4_9_10_5 : ∀ (i : L0_4_9_10_5.Input) (o : L0_4_9_10_5.Output), L0_4_9_10_5.Spec.pre i → TrainDatum_post_4_9_10_5 i o → L0_4_9_10_5.Spec.post i o := by
  intros
  first
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; done)
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; omega)
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; decide)
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2]; grind)
  | (unfold TrainDatum_pre_4_9_10_5 TrainDatum_post_4_9_10_5 at *; simp_all; done)
  | (simp_all [TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5, L0_4_9_10_5.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2])

theorem trace_pre_TrainDatum_4_9_9_2 : ∀ i : L0_4_9_9_2.Input, L0_4_9_9_2.Spec.pre i → TrainDatum_pre_4_9_9_2 i := by
  intros
  first
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5]; done)
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5]; omega)
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5]; decide)
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5]; grind)
  | (unfold TrainDatum_pre_4_9_9_2 TrainDatum_post_4_9_9_2 at *; simp_all; done)
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5])

theorem trace_post_TrainDatum_4_9_9_2 : ∀ (i : L0_4_9_9_2.Input) (o : L0_4_9_9_2.Output), L0_4_9_9_2.Spec.pre i → TrainDatum_post_4_9_9_2 i o → L0_4_9_9_2.Spec.post i o := by
  intros
  first
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5]; done)
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5]; omega)
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5]; decide)
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5]; grind)
  | (unfold TrainDatum_pre_4_9_9_2 TrainDatum_post_4_9_9_2 at *; simp_all; done)
  | (simp_all [TrainDatum_pre_4_9_9_2, TrainDatum_post_4_9_9_2, L0_4_9_9_2.Spec, TrainDatum_pre_4_1_2_10, TrainDatum_post_4_1_2_10, TrainDatum_pre_4_9_10_5, TrainDatum_post_4_9_10_5])

theorem po1_Confirm_TrainDatum : Contract.Compatible ConfirmContract TrainDatumContract := by
  intro m m' hpre hpost
  cases m with
  | req_4_1_2_10 i => cases hpost; exact trace_pre_TrainDatum_4_1_2_10 i hpre
  | res_4_1_2_10 o => cases hpost; exact trivial
  | req_4_1_3_4b i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_1_3_4b o => cases hpost; exact trivial
  | req_4_9_10_5 i => cases hpost; exact trace_pre_TrainDatum_4_9_10_5 i hpre
  | res_4_9_10_5 o => cases hpost; exact trivial
  | req_4_9_5_1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_9_5_1 o => cases hpost; exact trivial
  | req_4_9_9_1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_9_9_1 o => cases hpost; exact trivial
  | req_4_9_9_2 i => cases hpost; exact trace_pre_TrainDatum_4_9_9_2 i hpre
  | res_4_9_9_2 o => cases hpost; exact trivial

theorem po2_TrainDatumSys : Contract.Refines ((ConfirmContract).seq TrainDatumContract) TrainDatumSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_4_1_2_10 i => exact h
    | res_4_1_2_10 o => cases h
    | req_4_1_3_4b i => exact trace_pre_Confirm_4_1_3_4b i h
    | res_4_1_3_4b o => cases h
    | req_4_9_10_5 i => exact h
    | res_4_9_10_5 o => cases h
    | req_4_9_5_1 i => exact trace_pre_Confirm_4_9_5_1 i h
    | res_4_9_5_1 o => cases h
    | req_4_9_9_1 i => exact trace_pre_Confirm_4_9_9_1 i h
    | res_4_9_9_1 o => cases h
    | req_4_9_9_2 i => exact h
    | res_4_9_9_2 o => cases h
  · intro m z hpre h
    obtain ⟨y1, h1, h2⟩ := h
    cases m with
    | req_4_1_2_10 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_TrainDatum_4_1_2_10 i o hpre h2⟩
    | res_4_1_2_10 o => cases hpre
    | req_4_1_3_4b i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Confirm_4_1_3_4b i o hpre h1⟩
    | res_4_1_3_4b o => cases hpre
    | req_4_9_10_5 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_TrainDatum_4_9_10_5 i o hpre h2⟩
    | res_4_9_10_5 o => cases hpre
    | req_4_9_5_1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Confirm_4_9_5_1 i o hpre h1⟩
    | res_4_9_5_1 o => cases hpre
    | req_4_9_9_1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2
      exact Exists.intro _ ⟨rfl, trace_post_Confirm_4_9_9_1 i o hpre h1⟩
    | res_4_9_9_1 o => cases hpre
    | req_4_9_9_2 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2
      exact Exists.intro _ ⟨rfl, trace_post_TrainDatum_4_9_9_2 i o hpre h2⟩
    | res_4_9_9_2 o => cases hpre

theorem system_sound_TrainDatumSys {f1 : TrainDatumSysMsg → TrainDatumSysMsg} {f2 : TrainDatumSysMsg → TrainDatumSysMsg}
    (h1 : ConfirmContract.Satisfies f1)
    (h2 : TrainDatumContract.Satisfies f2) :
    TrainDatumSysSystemSpec.Satisfies (f2 ∘ f1) :=
  Contract.system_sound po1_Confirm_TrainDatum po2_TrainDatumSys h1 h2
