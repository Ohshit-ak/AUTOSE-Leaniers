import ContractForge
open ContractForge

-- L1 architecture of RequestSys (generated; statements by the harness)

-- locked context sha 003f6565a42f; chain: Event → Request → Temperature → Status → Thermostat

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_3_1_1_2_1_s1
-- 3.1.1.2.1/S1
structure Thermostat where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  thermostats : List Thermostat
  deriving DecidableEq, Repr

structure Output where
  thermostats : List Thermostat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.thermostats.Nodup ∧ i.thermostats.all (fun t => 0 < t.id)
  post := fun i o => o.thermostats = i.thermostats ∧
                     ∀ t ∈ o.thermostats, 0 < t.id
end L0_3_1_1_2_1_s1

namespace L0_3_1_1_2_3_s2
-- 3.1.1.2.3/S2
structure Thermostat where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  thermostats : List Thermostat
  deriving DecidableEq, Repr

structure Output where
  initialized : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.thermostats.Nodup ∧ i.thermostats.all (fun t => t.id ≠ 0)
  post := fun i o => o.initialized = true
end L0_3_1_1_2_3_s2

namespace L0_3_1_1_3_1_s1
-- 3.1.1.3.1/S1
structure Input where
  maxUnits : Nat
  currentUnits : Nat
  deriving DecidableEq, Repr

structure Output where
  currentUnits : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.maxUnits ∧ i.currentUnits ≤ i.maxUnits
  post := fun i o => o.currentUnits = i.currentUnits ∧
                     o.currentUnits ≤ i.maxUnits
end L0_3_1_1_3_1_s1

namespace L0_3_1_1_3_3_s1
-- 3.1.1.3.3/S1
structure HeatingUnit where
  id : Nat
  status : Bool
  deriving DecidableEq, Repr

structure CoolingUnit where
  id : Nat
  status : Bool
  deriving DecidableEq, Repr

structure Input where
  maxHeatingUnits : Nat
  maxCoolingUnits : Nat
  heatingUnits : List HeatingUnit
  coolingUnits : List CoolingUnit
  deriving DecidableEq, Repr

structure Output where
  maxHeatingUnits : Nat
  maxCoolingUnits : Nat
  heatingUnits : List HeatingUnit
  coolingUnits : List CoolingUnit
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.maxHeatingUnits > 0 ∧ i.maxCoolingUnits > 0
  post := fun i o => o.maxHeatingUnits = i.maxHeatingUnits ∧
                     o.maxCoolingUnits = i.maxCoolingUnits ∧
                     o.heatingUnits = i.heatingUnits ∧
                     o.coolingUnits = i.coolingUnits
end L0_3_1_1_3_3_s1

namespace L0_3_1_10_3_s3
-- 3.1.10.3/S3
structure Event where
  date : String
  time : String
  description : String
  deriving DecidableEq, Repr

structure Input where
  selectedReport : String
  events : List Event
  deriving DecidableEq, Repr

structure Output where
  reportFile : String
  events : List Event
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedReport = "operational history"
  post := fun i o => o.reportFile ≠ "" ∧
                     List.Pairwise (fun a b => a.date ≤ b.date ∧ a.time ≤ b.time) o.events ∧
                     o.events.length = i.events.length ∧
                     ∀ e ∈ i.events, ∃ e' ∈ o.events, e' = e
end L0_3_1_10_3_s3

namespace L0_3_1_3_3_s1
-- 3.1.3.3/S1
structure Input where
  temperatureSetting : Nat
  currentTemperature : Nat
  deriving DecidableEq, Repr

structure Output where
  temperatureSetting : Nat
  currentTemperature : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => (o.temperatureSetting = i.temperatureSetting ∧
                      o.currentTemperature = i.currentTemperature) ∧
                     (o.temperatureSetting ≠ i.temperatureSetting →
                      o.temperatureSetting = i.temperatureSetting) ∧
                     (o.currentTemperature ≠ i.currentTemperature →
                      o.currentTemperature = i.currentTemperature)
end L0_3_1_3_3_s1

namespace L0_3_1_3_3_s3
-- 3.1.3.3/S3
structure Input where
  temperature : Nat
  valid_min   : Nat
  valid_max   : Nat
  deriving DecidableEq, Repr

structure Output where
  within_range : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.valid_min < i.valid_max
  post := fun i o => o.within_range = true ↔ i.temperature ≥ i.valid_min ∧ i.temperature ≤ i.valid_max
end L0_3_1_3_3_s3

namespace L0_3_1_4_1_1_s1
-- 3.1.4.1.1/S1
structure Input where
  temperature : Nat
  overtempValues : Nat
  deriving DecidableEq, Repr

structure Output where
  status : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.temperature ≤ 1000 ∧ i.overtempValues ≤ 1000
  post := fun i o => o.status = true ↔ i.temperature > i.overtempValues
end L0_3_1_4_1_1_s1

namespace L0_3_1_4_1_3_s1
-- 3.1.4.1.3/S1
structure Input where
  reportedTemp : Nat
  setting      : Nat
  upperLimit   : Nat
  lowerLimit   : Nat
  deriving DecidableEq, Repr

structure Output where
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.upperLimit > i.lowerLimit
  post := fun i o => o.status = "within limits" ↔ i.reportedTemp ≤ i.upperLimit ∧ i.reportedTemp ≥ i.lowerLimit
end L0_3_1_4_1_3_s1

namespace L0_3_1_5_1_1_s2
-- 3.1.5.1.1/S2
structure Input where
  runningUnits : Nat
  maxUnits     : Nat
  deriving DecidableEq, Repr

structure Output where
  runningUnits : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.runningUnits ≤ i.maxUnits
  post := fun i o => o.runningUnits = min i.runningUnits i.maxUnits
end L0_3_1_5_1_1_s2

namespace L0_3_1_5_1_3_s3
-- 3.1.5.1.3/S3
structure Input where
  unitId : Nat
  status : String
  deriving DecidableEq, Repr

structure Output where
  canHonor : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.status ∈ ["off", "error"]
  post := fun i o => o.canHonor = true ↔ i.status = "off"
end L0_3_1_5_1_3_s3

namespace L0_3_1_5_1_3_s4
-- 3.1.5.1.3/S4
structure Input where
  maxUnits : Nat
  runningUnits : Nat
  request : Bool
  deriving DecidableEq, Repr

structure Output where
  maxUnits : Nat
  runningUnits : Nat
  inQueue : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.runningUnits ≤ i.maxUnits
  post := fun i o => (o.runningUnits = i.runningUnits + 1 ∧ o.inQueue = false) ↔
                     (i.request = true ∧ i.runningUnits = i.maxUnits) ∧
                     (o.runningUnits = i.runningUnits ∧ o.inQueue = true →
                      i.request = true ∧ i.runningUnits < i.maxUnits)
end L0_3_1_5_1_3_s4

namespace L0_3_1_5_1_3_s5
-- 3.1.5.1.3/S5
structure Input where
  maxUnits : Nat
  runningUnits : Nat
  unitId : Nat
  deriving DecidableEq, Repr

structure Output where
  requestGenerated : Bool
  unitId : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.runningUnits < i.maxUnits
  post := fun i o => o.requestGenerated = true ∧
                     o.unitId = i.unitId ∧
                     (o.requestGenerated = true ↔ i.runningUnits + 1 ≤ i.maxUnits)
end L0_3_1_5_1_3_s5

namespace L0_3_1_6_3_s1
-- 3.1.6.3/S1
structure Input where
  unitId : Nat
  requestedStatus : String
  deriving DecidableEq, Repr

structure Output where
  unitId : Nat
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.requestedStatus = "ON" ∨ i.requestedStatus = "OFF"
  post := fun i o => o.unitId = i.unitId ∧
                     (o.status = "ON" ↔ i.requestedStatus = "ON") ∧
                     (o.status = "OFF" ↔ i.requestedStatus = "OFF")
end L0_3_1_6_3_s1

namespace L0_3_1_6_3_s5
-- 3.1.6.3/S5
structure StatusChange where
  unitId : Nat
  status : String
  timestamp : Nat
  deriving DecidableEq, Repr

structure Input where
  units : List StatusChange
  deriving DecidableEq, Repr

structure Output where
  events : List StatusChange
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.units.length > 0
  post := fun i o => o.events.length = i.units.length ∧
                     (∀ j ∈ i.units, ∃ e ∈ o.events, e.unitId = j.unitId ∧ e.status = j.status ∧ e.timestamp = j.timestamp) ∧
                     (∀ e ∈ o.events, ∃ j ∈ i.units, e.unitId = j.unitId ∧ e.status = j.status ∧ e.timestamp = j.timestamp)
end L0_3_1_6_3_s5

/-- Messages of RequestSys: a request to and a response from each operation. -/
inductive RequestSysMsg where
  | req_3_1_1_2_1_s1 (i : L0_3_1_1_2_1_s1.Input)
  | res_3_1_1_2_1_s1 (o : L0_3_1_1_2_1_s1.Output)
  | req_3_1_1_2_3_s2 (i : L0_3_1_1_2_3_s2.Input)
  | res_3_1_1_2_3_s2 (o : L0_3_1_1_2_3_s2.Output)
  | req_3_1_1_3_1_s1 (i : L0_3_1_1_3_1_s1.Input)
  | res_3_1_1_3_1_s1 (o : L0_3_1_1_3_1_s1.Output)
  | req_3_1_1_3_3_s1 (i : L0_3_1_1_3_3_s1.Input)
  | res_3_1_1_3_3_s1 (o : L0_3_1_1_3_3_s1.Output)
  | req_3_1_10_3_s3 (i : L0_3_1_10_3_s3.Input)
  | res_3_1_10_3_s3 (o : L0_3_1_10_3_s3.Output)
  | req_3_1_3_3_s1 (i : L0_3_1_3_3_s1.Input)
  | res_3_1_3_3_s1 (o : L0_3_1_3_3_s1.Output)
  | req_3_1_3_3_s3 (i : L0_3_1_3_3_s3.Input)
  | res_3_1_3_3_s3 (o : L0_3_1_3_3_s3.Output)
  | req_3_1_4_1_1_s1 (i : L0_3_1_4_1_1_s1.Input)
  | res_3_1_4_1_1_s1 (o : L0_3_1_4_1_1_s1.Output)
  | req_3_1_4_1_3_s1 (i : L0_3_1_4_1_3_s1.Input)
  | res_3_1_4_1_3_s1 (o : L0_3_1_4_1_3_s1.Output)
  | req_3_1_5_1_1_s2 (i : L0_3_1_5_1_1_s2.Input)
  | res_3_1_5_1_1_s2 (o : L0_3_1_5_1_1_s2.Output)
  | req_3_1_5_1_3_s3 (i : L0_3_1_5_1_3_s3.Input)
  | res_3_1_5_1_3_s3 (o : L0_3_1_5_1_3_s3.Output)
  | req_3_1_5_1_3_s4 (i : L0_3_1_5_1_3_s4.Input)
  | res_3_1_5_1_3_s4 (o : L0_3_1_5_1_3_s4.Output)
  | req_3_1_5_1_3_s5 (i : L0_3_1_5_1_3_s5.Input)
  | res_3_1_5_1_3_s5 (o : L0_3_1_5_1_3_s5.Output)
  | req_3_1_6_3_s1 (i : L0_3_1_6_3_s1.Input)
  | res_3_1_6_3_s1 (o : L0_3_1_6_3_s1.Output)
  | req_3_1_6_3_s5 (i : L0_3_1_6_3_s5.Input)
  | res_3_1_6_3_s5 (o : L0_3_1_6_3_s5.Output)

/-- The system spec of RequestSys: every L0 spec of the group, one case per operation. -/
def RequestSysSystemSpec : Contract RequestSysMsg RequestSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_1_s1 i => L0_3_1_1_2_1_s1.Spec.pre i
    | .req_3_1_1_2_3_s2 i => L0_3_1_1_2_3_s2.Spec.pre i
    | .req_3_1_1_3_1_s1 i => L0_3_1_1_3_1_s1.Spec.pre i
    | .req_3_1_1_3_3_s1 i => L0_3_1_1_3_3_s1.Spec.pre i
    | .req_3_1_10_3_s3 i => L0_3_1_10_3_s3.Spec.pre i
    | .req_3_1_3_3_s1 i => L0_3_1_3_3_s1.Spec.pre i
    | .req_3_1_3_3_s3 i => L0_3_1_3_3_s3.Spec.pre i
    | .req_3_1_4_1_1_s1 i => L0_3_1_4_1_1_s1.Spec.pre i
    | .req_3_1_4_1_3_s1 i => L0_3_1_4_1_3_s1.Spec.pre i
    | .req_3_1_5_1_1_s2 i => L0_3_1_5_1_1_s2.Spec.pre i
    | .req_3_1_5_1_3_s3 i => L0_3_1_5_1_3_s3.Spec.pre i
    | .req_3_1_5_1_3_s4 i => L0_3_1_5_1_3_s4.Spec.pre i
    | .req_3_1_5_1_3_s5 i => L0_3_1_5_1_3_s5.Spec.pre i
    | .req_3_1_6_3_s1 i => L0_3_1_6_3_s1.Spec.pre i
    | .req_3_1_6_3_s5 i => L0_3_1_6_3_s5.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_3_1_1_2_1_s1 i => ∃ o, m' = .res_3_1_1_2_1_s1 o ∧ L0_3_1_1_2_1_s1.Spec.post i o
    | .req_3_1_1_2_3_s2 i => ∃ o, m' = .res_3_1_1_2_3_s2 o ∧ L0_3_1_1_2_3_s2.Spec.post i o
    | .req_3_1_1_3_1_s1 i => ∃ o, m' = .res_3_1_1_3_1_s1 o ∧ L0_3_1_1_3_1_s1.Spec.post i o
    | .req_3_1_1_3_3_s1 i => ∃ o, m' = .res_3_1_1_3_3_s1 o ∧ L0_3_1_1_3_3_s1.Spec.post i o
    | .req_3_1_10_3_s3 i => ∃ o, m' = .res_3_1_10_3_s3 o ∧ L0_3_1_10_3_s3.Spec.post i o
    | .req_3_1_3_3_s1 i => ∃ o, m' = .res_3_1_3_3_s1 o ∧ L0_3_1_3_3_s1.Spec.post i o
    | .req_3_1_3_3_s3 i => ∃ o, m' = .res_3_1_3_3_s3 o ∧ L0_3_1_3_3_s3.Spec.post i o
    | .req_3_1_4_1_1_s1 i => ∃ o, m' = .res_3_1_4_1_1_s1 o ∧ L0_3_1_4_1_1_s1.Spec.post i o
    | .req_3_1_4_1_3_s1 i => ∃ o, m' = .res_3_1_4_1_3_s1 o ∧ L0_3_1_4_1_3_s1.Spec.post i o
    | .req_3_1_5_1_1_s2 i => ∃ o, m' = .res_3_1_5_1_1_s2 o ∧ L0_3_1_5_1_1_s2.Spec.post i o
    | .req_3_1_5_1_3_s3 i => ∃ o, m' = .res_3_1_5_1_3_s3 o ∧ L0_3_1_5_1_3_s3.Spec.post i o
    | .req_3_1_5_1_3_s4 i => ∃ o, m' = .res_3_1_5_1_3_s4 o ∧ L0_3_1_5_1_3_s4.Spec.post i o
    | .req_3_1_5_1_3_s5 i => ∃ o, m' = .res_3_1_5_1_3_s5 o ∧ L0_3_1_5_1_3_s5.Spec.post i o
    | .req_3_1_6_3_s1 i => ∃ o, m' = .res_3_1_6_3_s1 o ∧ L0_3_1_6_3_s1.Spec.post i o
    | .req_3_1_6_3_s5 i => ∃ o, m' = .res_3_1_6_3_s5 o ∧ L0_3_1_6_3_s5.Spec.post i o
    | _ => False

-- ===== component Event =====

def Event_pre_3_1_10_3_s3 (i : L0_3_1_10_3_s3.Input) : Prop := i.selectedReport = "operational history"
def Event_post_3_1_10_3_s3 (i : L0_3_1_10_3_s3.Input) (o : L0_3_1_10_3_s3.Output) : Prop := 
  o.reportFile ≠ "" ∧
  List.Pairwise (fun a b => a.date ≤ b.date ∧ a.time ≤ b.time) o.events ∧
  o.events.length = i.events.length ∧
  ∀ e ∈ i.events, ∃ e' ∈ o.events, e' = e

def Event_pre_3_1_6_3_s5 (i : L0_3_1_6_3_s5.Input) : Prop := i.units.length > 0
def Event_post_3_1_6_3_s5 (i : L0_3_1_6_3_s5.Input) (o : L0_3_1_6_3_s5.Output) : Prop := 
  o.events.length = i.units.length ∧
  (∀ j ∈ i.units, ∃ e ∈ o.events, e.unitId = j.unitId ∧ e.status = j.status ∧ e.timestamp = j.timestamp) ∧
  (∀ e ∈ o.events, ∃ j ∈ i.units, e.unitId = j.unitId ∧ e.status = j.status ∧ e.timestamp = j.timestamp)

/-- Component Event: owns 3.1.10.3/S3, 3.1.6.3/S5. -/
def EventContract : Contract RequestSysMsg RequestSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_1_s1 i => L0_3_1_1_2_1_s1.Spec.pre i
    | .req_3_1_1_2_3_s2 i => L0_3_1_1_2_3_s2.Spec.pre i
    | .req_3_1_1_3_1_s1 i => L0_3_1_1_3_1_s1.Spec.pre i
    | .req_3_1_1_3_3_s1 i => L0_3_1_1_3_3_s1.Spec.pre i
    | .req_3_1_10_3_s3 i => Event_pre_3_1_10_3_s3 i
    | .req_3_1_3_3_s1 i => L0_3_1_3_3_s1.Spec.pre i
    | .req_3_1_3_3_s3 i => L0_3_1_3_3_s3.Spec.pre i
    | .req_3_1_4_1_1_s1 i => L0_3_1_4_1_1_s1.Spec.pre i
    | .req_3_1_4_1_3_s1 i => L0_3_1_4_1_3_s1.Spec.pre i
    | .req_3_1_5_1_1_s2 i => L0_3_1_5_1_1_s2.Spec.pre i
    | .req_3_1_5_1_3_s3 i => L0_3_1_5_1_3_s3.Spec.pre i
    | .req_3_1_5_1_3_s4 i => L0_3_1_5_1_3_s4.Spec.pre i
    | .req_3_1_5_1_3_s5 i => L0_3_1_5_1_3_s5.Spec.pre i
    | .req_3_1_6_3_s1 i => L0_3_1_6_3_s1.Spec.pre i
    | .req_3_1_6_3_s5 i => Event_pre_3_1_6_3_s5 i
    | _ => True
  post := fun m m' => match m with
    | .req_3_1_10_3_s3 i => ∃ o, m' = .res_3_1_10_3_s3 o ∧ Event_post_3_1_10_3_s3 i o
    | .req_3_1_6_3_s5 i => ∃ o, m' = .res_3_1_6_3_s5 o ∧ Event_post_3_1_6_3_s5 i o
    | _ => m' = m

theorem trace_pre_Event_3_1_10_3_s3 : ∀ i : L0_3_1_10_3_s3.Input, L0_3_1_10_3_s3.Spec.pre i → Event_pre_3_1_10_3_s3 i := by
  intros
  first
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5]; done)
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5]; omega)
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5]; decide)
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5]; grind)
  | (unfold Event_pre_3_1_10_3_s3 Event_post_3_1_10_3_s3 at *; simp_all; done)
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5])

theorem trace_post_Event_3_1_10_3_s3 : ∀ (i : L0_3_1_10_3_s3.Input) (o : L0_3_1_10_3_s3.Output), L0_3_1_10_3_s3.Spec.pre i → Event_post_3_1_10_3_s3 i o → L0_3_1_10_3_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5]; done)
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5]; omega)
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5]; decide)
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5]; grind)
  | (unfold Event_pre_3_1_10_3_s3 Event_post_3_1_10_3_s3 at *; simp_all; done)
  | (simp_all [Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3, L0_3_1_10_3_s3.Spec, Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5])

theorem trace_pre_Event_3_1_6_3_s5 : ∀ i : L0_3_1_6_3_s5.Input, L0_3_1_6_3_s5.Spec.pre i → Event_pre_3_1_6_3_s5 i := by
  intros
  first
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3]; done)
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3]; omega)
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3]; decide)
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3]; grind)
  | (unfold Event_pre_3_1_6_3_s5 Event_post_3_1_6_3_s5 at *; simp_all; done)
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3])

theorem trace_post_Event_3_1_6_3_s5 : ∀ (i : L0_3_1_6_3_s5.Input) (o : L0_3_1_6_3_s5.Output), L0_3_1_6_3_s5.Spec.pre i → Event_post_3_1_6_3_s5 i o → L0_3_1_6_3_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3]; done)
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3]; omega)
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3]; decide)
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3]; grind)
  | (unfold Event_pre_3_1_6_3_s5 Event_post_3_1_6_3_s5 at *; simp_all; done)
  | (simp_all [Event_pre_3_1_6_3_s5, Event_post_3_1_6_3_s5, L0_3_1_6_3_s5.Spec, Event_pre_3_1_10_3_s3, Event_post_3_1_10_3_s3])

-- ===== component Request =====

def Request_pre_3_1_1_3_1_s1 (i : L0_3_1_1_3_1_s1.Input) : Prop := i.currentUnits ≤ i.maxUnits
def Request_post_3_1_1_3_1_s1 (i : L0_3_1_1_3_1_s1.Input) (o : L0_3_1_1_3_1_s1.Output) : Prop := o.currentUnits = i.currentUnits ∧ o.currentUnits ≤ i.maxUnits

def Request_pre_3_1_1_3_3_s1 (i : L0_3_1_1_3_3_s1.Input) : Prop := i.maxHeatingUnits > 0 ∧ i.maxCoolingUnits > 0
def Request_post_3_1_1_3_3_s1 (i : L0_3_1_1_3_3_s1.Input) (o : L0_3_1_1_3_3_s1.Output) : Prop := 
  o.maxHeatingUnits = i.maxHeatingUnits ∧
  o.maxCoolingUnits = i.maxCoolingUnits ∧
  o.heatingUnits = i.heatingUnits ∧
  o.coolingUnits = i.coolingUnits

def Request_pre_3_1_5_1_1_s2 (i : L0_3_1_5_1_1_s2.Input) : Prop := i.runningUnits ≤ i.maxUnits
def Request_post_3_1_5_1_1_s2 (i : L0_3_1_5_1_1_s2.Input) (o : L0_3_1_5_1_1_s2.Output) : Prop := o.runningUnits = min i.runningUnits i.maxUnits

def Request_pre_3_1_5_1_3_s4 (i : L0_3_1_5_1_3_s4.Input) : Prop := i.runningUnits ≤ i.maxUnits
def Request_post_3_1_5_1_3_s4 (i : L0_3_1_5_1_3_s4.Input) (o : L0_3_1_5_1_3_s4.Output) : Prop := 
  (o.runningUnits = i.runningUnits + 1 ∧ o.inQueue = false) ↔
  (i.request = true ∧ i.runningUnits = i.maxUnits) ∧
  (o.runningUnits = i.runningUnits ∧ o.inQueue = true →
   i.request = true ∧ i.runningUnits < i.maxUnits)

def Request_pre_3_1_5_1_3_s5 (i : L0_3_1_5_1_3_s5.Input) : Prop := i.runningUnits < i.maxUnits
def Request_post_3_1_5_1_3_s5 (i : L0_3_1_5_1_3_s5.Input) (o : L0_3_1_5_1_3_s5.Output) : Prop := 
  o.requestGenerated = true ∧ o.unitId = i.unitId ∧ (o.requestGenerated = true ↔ i.runningUnits + 1 ≤ i.maxUnits)

/-- Component Request: owns 3.1.1.3.1/S1, 3.1.1.3.3/S1, 3.1.5.1.1/S2, 3.1.5.1.3/S4, 3.1.5.1.3/S5. -/
def RequestContract : Contract RequestSysMsg RequestSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_1_s1 i => L0_3_1_1_2_1_s1.Spec.pre i
    | .req_3_1_1_2_3_s2 i => L0_3_1_1_2_3_s2.Spec.pre i
    | .req_3_1_1_3_1_s1 i => Request_pre_3_1_1_3_1_s1 i
    | .req_3_1_1_3_3_s1 i => Request_pre_3_1_1_3_3_s1 i
    | .req_3_1_10_3_s3 i => L0_3_1_10_3_s3.Spec.pre i
    | .req_3_1_3_3_s1 i => L0_3_1_3_3_s1.Spec.pre i
    | .req_3_1_3_3_s3 i => L0_3_1_3_3_s3.Spec.pre i
    | .req_3_1_4_1_1_s1 i => L0_3_1_4_1_1_s1.Spec.pre i
    | .req_3_1_4_1_3_s1 i => L0_3_1_4_1_3_s1.Spec.pre i
    | .req_3_1_5_1_1_s2 i => Request_pre_3_1_5_1_1_s2 i
    | .req_3_1_5_1_3_s3 i => L0_3_1_5_1_3_s3.Spec.pre i
    | .req_3_1_5_1_3_s4 i => Request_pre_3_1_5_1_3_s4 i
    | .req_3_1_5_1_3_s5 i => Request_pre_3_1_5_1_3_s5 i
    | .req_3_1_6_3_s1 i => L0_3_1_6_3_s1.Spec.pre i
    | .req_3_1_6_3_s5 i => L0_3_1_6_3_s5.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_1_1_3_1_s1 i => ∃ o, m' = .res_3_1_1_3_1_s1 o ∧ Request_post_3_1_1_3_1_s1 i o
    | .req_3_1_1_3_3_s1 i => ∃ o, m' = .res_3_1_1_3_3_s1 o ∧ Request_post_3_1_1_3_3_s1 i o
    | .req_3_1_5_1_1_s2 i => ∃ o, m' = .res_3_1_5_1_1_s2 o ∧ Request_post_3_1_5_1_1_s2 i o
    | .req_3_1_5_1_3_s4 i => ∃ o, m' = .res_3_1_5_1_3_s4 o ∧ Request_post_3_1_5_1_3_s4 i o
    | .req_3_1_5_1_3_s5 i => ∃ o, m' = .res_3_1_5_1_3_s5 o ∧ Request_post_3_1_5_1_3_s5 i o
    | _ => m' = m

theorem trace_pre_Request_3_1_1_3_1_s1 : ∀ i : L0_3_1_1_3_1_s1.Input, L0_3_1_1_3_1_s1.Spec.pre i → Request_pre_3_1_1_3_1_s1 i := by
  intros
  first
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; done)
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; omega)
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; decide)
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; grind)
  | (unfold Request_pre_3_1_1_3_1_s1 Request_post_3_1_1_3_1_s1 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5])

theorem trace_post_Request_3_1_1_3_1_s1 : ∀ (i : L0_3_1_1_3_1_s1.Input) (o : L0_3_1_1_3_1_s1.Output), L0_3_1_1_3_1_s1.Spec.pre i → Request_post_3_1_1_3_1_s1 i o → L0_3_1_1_3_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; done)
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; omega)
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; decide)
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; grind)
  | (unfold Request_pre_3_1_1_3_1_s1 Request_post_3_1_1_3_1_s1 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, L0_3_1_1_3_1_s1.Spec, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5])

theorem trace_pre_Request_3_1_1_3_3_s1 : ∀ i : L0_3_1_1_3_3_s1.Input, L0_3_1_1_3_3_s1.Spec.pre i → Request_pre_3_1_1_3_3_s1 i := by
  intros
  first
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; done)
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; omega)
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; decide)
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; grind)
  | (unfold Request_pre_3_1_1_3_3_s1 Request_post_3_1_1_3_3_s1 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5])

theorem trace_post_Request_3_1_1_3_3_s1 : ∀ (i : L0_3_1_1_3_3_s1.Input) (o : L0_3_1_1_3_3_s1.Output), L0_3_1_1_3_3_s1.Spec.pre i → Request_post_3_1_1_3_3_s1 i o → L0_3_1_1_3_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; done)
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; omega)
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; decide)
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; grind)
  | (unfold Request_pre_3_1_1_3_3_s1 Request_post_3_1_1_3_3_s1 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, L0_3_1_1_3_3_s1.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5])

theorem trace_pre_Request_3_1_5_1_1_s2 : ∀ i : L0_3_1_5_1_1_s2.Input, L0_3_1_5_1_1_s2.Spec.pre i → Request_pre_3_1_5_1_1_s2 i := by
  intros
  first
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; done)
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; omega)
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; decide)
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; grind)
  | (unfold Request_pre_3_1_5_1_1_s2 Request_post_3_1_5_1_1_s2 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5])

theorem trace_post_Request_3_1_5_1_1_s2 : ∀ (i : L0_3_1_5_1_1_s2.Input) (o : L0_3_1_5_1_1_s2.Output), L0_3_1_5_1_1_s2.Spec.pre i → Request_post_3_1_5_1_1_s2 i o → L0_3_1_5_1_1_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; done)
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; omega)
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; decide)
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; grind)
  | (unfold Request_pre_3_1_5_1_1_s2 Request_post_3_1_5_1_1_s2 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, L0_3_1_5_1_1_s2.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5])

theorem trace_pre_Request_3_1_5_1_3_s4 : ∀ i : L0_3_1_5_1_3_s4.Input, L0_3_1_5_1_3_s4.Spec.pre i → Request_pre_3_1_5_1_3_s4 i := by
  intros
  first
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; done)
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; omega)
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; decide)
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; grind)
  | (unfold Request_pre_3_1_5_1_3_s4 Request_post_3_1_5_1_3_s4 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5])

theorem trace_post_Request_3_1_5_1_3_s4 : ∀ (i : L0_3_1_5_1_3_s4.Input) (o : L0_3_1_5_1_3_s4.Output), L0_3_1_5_1_3_s4.Spec.pre i → Request_post_3_1_5_1_3_s4 i o → L0_3_1_5_1_3_s4.Spec.post i o := by
  intros
  first
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; done)
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; omega)
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; decide)
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5]; grind)
  | (unfold Request_pre_3_1_5_1_3_s4 Request_post_3_1_5_1_3_s4 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4, L0_3_1_5_1_3_s4.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5])

theorem trace_pre_Request_3_1_5_1_3_s5 : ∀ i : L0_3_1_5_1_3_s5.Input, L0_3_1_5_1_3_s5.Spec.pre i → Request_pre_3_1_5_1_3_s5 i := by
  intros
  first
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4]; done)
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4]; omega)
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4]; decide)
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4]; grind)
  | (unfold Request_pre_3_1_5_1_3_s5 Request_post_3_1_5_1_3_s5 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4])

theorem trace_post_Request_3_1_5_1_3_s5 : ∀ (i : L0_3_1_5_1_3_s5.Input) (o : L0_3_1_5_1_3_s5.Output), L0_3_1_5_1_3_s5.Spec.pre i → Request_post_3_1_5_1_3_s5 i o → L0_3_1_5_1_3_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4]; done)
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4]; omega)
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4]; decide)
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4]; grind)
  | (unfold Request_pre_3_1_5_1_3_s5 Request_post_3_1_5_1_3_s5 at *; simp_all; done)
  | (simp_all [Request_pre_3_1_5_1_3_s5, Request_post_3_1_5_1_3_s5, L0_3_1_5_1_3_s5.Spec, Request_pre_3_1_1_3_1_s1, Request_post_3_1_1_3_1_s1, Request_pre_3_1_1_3_3_s1, Request_post_3_1_1_3_3_s1, Request_pre_3_1_5_1_1_s2, Request_post_3_1_5_1_1_s2, Request_pre_3_1_5_1_3_s4, Request_post_3_1_5_1_3_s4])

-- ===== component Temperature =====

def Temperature_pre_3_1_3_3_s1 (i : L0_3_1_3_3_s1.Input) : Prop := True
def Temperature_post_3_1_3_3_s1 (i : L0_3_1_3_3_s1.Input) (o : L0_3_1_3_3_s1.Output) : Prop := 
  o.temperatureSetting = i.temperatureSetting ∧ o.currentTemperature = i.currentTemperature

def Temperature_pre_3_1_3_3_s3 (i : L0_3_1_3_3_s3.Input) : Prop := i.valid_min < i.valid_max
def Temperature_post_3_1_3_3_s3 (i : L0_3_1_3_3_s3.Input) (o : L0_3_1_3_3_s3.Output) : Prop := o.within_range = true ↔ i.temperature ≥ i.valid_min ∧ i.temperature ≤ i.valid_max

def Temperature_pre_3_1_4_1_1_s1 (i : L0_3_1_4_1_1_s1.Input) : Prop := i.temperature ≤ 1000 ∧ i.overtempValues ≤ 1000
def Temperature_post_3_1_4_1_1_s1 (i : L0_3_1_4_1_1_s1.Input) (o : L0_3_1_4_1_1_s1.Output) : Prop := o.status = true ↔ i.temperature > i.overtempValues

/-- Component Temperature: owns 3.1.3.3/S1, 3.1.3.3/S3, 3.1.4.1.1/S1. -/
def TemperatureContract : Contract RequestSysMsg RequestSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_1_s1 i => L0_3_1_1_2_1_s1.Spec.pre i
    | .req_3_1_1_2_3_s2 i => L0_3_1_1_2_3_s2.Spec.pre i
    | .req_3_1_1_3_1_s1 i => L0_3_1_1_3_1_s1.Spec.pre i
    | .req_3_1_1_3_3_s1 i => L0_3_1_1_3_3_s1.Spec.pre i
    | .req_3_1_10_3_s3 i => L0_3_1_10_3_s3.Spec.pre i
    | .req_3_1_3_3_s1 i => Temperature_pre_3_1_3_3_s1 i
    | .req_3_1_3_3_s3 i => Temperature_pre_3_1_3_3_s3 i
    | .req_3_1_4_1_1_s1 i => Temperature_pre_3_1_4_1_1_s1 i
    | .req_3_1_4_1_3_s1 i => L0_3_1_4_1_3_s1.Spec.pre i
    | .req_3_1_5_1_1_s2 i => L0_3_1_5_1_1_s2.Spec.pre i
    | .req_3_1_5_1_3_s3 i => L0_3_1_5_1_3_s3.Spec.pre i
    | .req_3_1_5_1_3_s4 i => L0_3_1_5_1_3_s4.Spec.pre i
    | .req_3_1_5_1_3_s5 i => L0_3_1_5_1_3_s5.Spec.pre i
    | .req_3_1_6_3_s1 i => L0_3_1_6_3_s1.Spec.pre i
    | .req_3_1_6_3_s5 i => L0_3_1_6_3_s5.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_1_3_3_s1 i => ∃ o, m' = .res_3_1_3_3_s1 o ∧ Temperature_post_3_1_3_3_s1 i o
    | .req_3_1_3_3_s3 i => ∃ o, m' = .res_3_1_3_3_s3 o ∧ Temperature_post_3_1_3_3_s3 i o
    | .req_3_1_4_1_1_s1 i => ∃ o, m' = .res_3_1_4_1_1_s1 o ∧ Temperature_post_3_1_4_1_1_s1 i o
    | _ => m' = m

theorem trace_pre_Temperature_3_1_3_3_s1 : ∀ i : L0_3_1_3_3_s1.Input, L0_3_1_3_3_s1.Spec.pre i → Temperature_pre_3_1_3_3_s1 i := by
  intros
  first
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; done)
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; omega)
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; decide)
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; grind)
  | (unfold Temperature_pre_3_1_3_3_s1 Temperature_post_3_1_3_3_s1 at *; simp_all; done)
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1])

theorem trace_post_Temperature_3_1_3_3_s1 : ∀ (i : L0_3_1_3_3_s1.Input) (o : L0_3_1_3_3_s1.Output), L0_3_1_3_3_s1.Spec.pre i → Temperature_post_3_1_3_3_s1 i o → L0_3_1_3_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; done)
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; omega)
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; decide)
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; grind)
  | (unfold Temperature_pre_3_1_3_3_s1 Temperature_post_3_1_3_3_s1 at *; simp_all; done)
  | (simp_all [Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, L0_3_1_3_3_s1.Spec, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1])

theorem trace_pre_Temperature_3_1_3_3_s3 : ∀ i : L0_3_1_3_3_s3.Input, L0_3_1_3_3_s3.Spec.pre i → Temperature_pre_3_1_3_3_s3 i := by
  intros
  first
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; done)
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; omega)
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; decide)
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; grind)
  | (unfold Temperature_pre_3_1_3_3_s3 Temperature_post_3_1_3_3_s3 at *; simp_all; done)
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1])

theorem trace_post_Temperature_3_1_3_3_s3 : ∀ (i : L0_3_1_3_3_s3.Input) (o : L0_3_1_3_3_s3.Output), L0_3_1_3_3_s3.Spec.pre i → Temperature_post_3_1_3_3_s3 i o → L0_3_1_3_3_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; done)
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; omega)
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; decide)
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1]; grind)
  | (unfold Temperature_pre_3_1_3_3_s3 Temperature_post_3_1_3_3_s3 at *; simp_all; done)
  | (simp_all [Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3, L0_3_1_3_3_s3.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1])

theorem trace_pre_Temperature_3_1_4_1_1_s1 : ∀ i : L0_3_1_4_1_1_s1.Input, L0_3_1_4_1_1_s1.Spec.pre i → Temperature_pre_3_1_4_1_1_s1 i := by
  intros
  first
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3]; done)
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3]; omega)
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3]; decide)
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3]; grind)
  | (unfold Temperature_pre_3_1_4_1_1_s1 Temperature_post_3_1_4_1_1_s1 at *; simp_all; done)
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3])

theorem trace_post_Temperature_3_1_4_1_1_s1 : ∀ (i : L0_3_1_4_1_1_s1.Input) (o : L0_3_1_4_1_1_s1.Output), L0_3_1_4_1_1_s1.Spec.pre i → Temperature_post_3_1_4_1_1_s1 i o → L0_3_1_4_1_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3]; done)
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3]; omega)
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3]; decide)
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3]; grind)
  | (unfold Temperature_pre_3_1_4_1_1_s1 Temperature_post_3_1_4_1_1_s1 at *; simp_all; done)
  | (simp_all [Temperature_pre_3_1_4_1_1_s1, Temperature_post_3_1_4_1_1_s1, L0_3_1_4_1_1_s1.Spec, Temperature_pre_3_1_3_3_s1, Temperature_post_3_1_3_3_s1, Temperature_pre_3_1_3_3_s3, Temperature_post_3_1_3_3_s3])

-- ===== component Status =====

def Status_pre_3_1_4_1_3_s1 (i : L0_3_1_4_1_3_s1.Input) : Prop := True
def Status_post_3_1_4_1_3_s1 (i : L0_3_1_4_1_3_s1.Input) (o : L0_3_1_4_1_3_s1.Output) : Prop := o.status = "within limits" ↔ i.reportedTemp ≤ i.upperLimit ∧ i.reportedTemp ≥ i.lowerLimit

def Status_pre_3_1_5_1_3_s3 (i : L0_3_1_5_1_3_s3.Input) : Prop := i.status ∈ ["off", "error"]
def Status_post_3_1_5_1_3_s3 (i : L0_3_1_5_1_3_s3.Input) (o : L0_3_1_5_1_3_s3.Output) : Prop := o.canHonor = true ↔ i.status = "off"

def Status_pre_3_1_6_3_s1 (i : L0_3_1_6_3_s1.Input) : Prop := True
def Status_post_3_1_6_3_s1 (i : L0_3_1_6_3_s1.Input) (o : L0_3_1_6_3_s1.Output) : Prop := 
  o.unitId = i.unitId ∧
  (o.status = "ON" ↔ i.requestedStatus = "ON") ∧
  (o.status = "OFF" ↔ i.requestedStatus = "OFF")

/-- Component Status: owns 3.1.4.1.3/S1, 3.1.5.1.3/S3, 3.1.6.3/S1. -/
def StatusContract : Contract RequestSysMsg RequestSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_1_s1 i => L0_3_1_1_2_1_s1.Spec.pre i
    | .req_3_1_1_2_3_s2 i => L0_3_1_1_2_3_s2.Spec.pre i
    | .req_3_1_1_3_1_s1 i => L0_3_1_1_3_1_s1.Spec.pre i
    | .req_3_1_1_3_3_s1 i => L0_3_1_1_3_3_s1.Spec.pre i
    | .req_3_1_10_3_s3 i => L0_3_1_10_3_s3.Spec.pre i
    | .req_3_1_3_3_s1 i => L0_3_1_3_3_s1.Spec.pre i
    | .req_3_1_3_3_s3 i => L0_3_1_3_3_s3.Spec.pre i
    | .req_3_1_4_1_1_s1 i => L0_3_1_4_1_1_s1.Spec.pre i
    | .req_3_1_4_1_3_s1 i => Status_pre_3_1_4_1_3_s1 i
    | .req_3_1_5_1_1_s2 i => L0_3_1_5_1_1_s2.Spec.pre i
    | .req_3_1_5_1_3_s3 i => Status_pre_3_1_5_1_3_s3 i
    | .req_3_1_5_1_3_s4 i => L0_3_1_5_1_3_s4.Spec.pre i
    | .req_3_1_5_1_3_s5 i => L0_3_1_5_1_3_s5.Spec.pre i
    | .req_3_1_6_3_s1 i => Status_pre_3_1_6_3_s1 i
    | .req_3_1_6_3_s5 i => L0_3_1_6_3_s5.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_1_4_1_3_s1 i => ∃ o, m' = .res_3_1_4_1_3_s1 o ∧ Status_post_3_1_4_1_3_s1 i o
    | .req_3_1_5_1_3_s3 i => ∃ o, m' = .res_3_1_5_1_3_s3 o ∧ Status_post_3_1_5_1_3_s3 i o
    | .req_3_1_6_3_s1 i => ∃ o, m' = .res_3_1_6_3_s1 o ∧ Status_post_3_1_6_3_s1 i o
    | _ => m' = m

theorem trace_pre_Status_3_1_4_1_3_s1 : ∀ i : L0_3_1_4_1_3_s1.Input, L0_3_1_4_1_3_s1.Spec.pre i → Status_pre_3_1_4_1_3_s1 i := by
  intros
  first
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; done)
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; omega)
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; decide)
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; grind)
  | (unfold Status_pre_3_1_4_1_3_s1 Status_post_3_1_4_1_3_s1 at *; simp_all; done)
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1])

theorem trace_post_Status_3_1_4_1_3_s1 : ∀ (i : L0_3_1_4_1_3_s1.Input) (o : L0_3_1_4_1_3_s1.Output), L0_3_1_4_1_3_s1.Spec.pre i → Status_post_3_1_4_1_3_s1 i o → L0_3_1_4_1_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; done)
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; omega)
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; decide)
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; grind)
  | (unfold Status_pre_3_1_4_1_3_s1 Status_post_3_1_4_1_3_s1 at *; simp_all; done)
  | (simp_all [Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, L0_3_1_4_1_3_s1.Spec, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1])

theorem trace_pre_Status_3_1_5_1_3_s3 : ∀ i : L0_3_1_5_1_3_s3.Input, L0_3_1_5_1_3_s3.Spec.pre i → Status_pre_3_1_5_1_3_s3 i := by
  intros
  first
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; done)
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; omega)
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; decide)
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; grind)
  | (unfold Status_pre_3_1_5_1_3_s3 Status_post_3_1_5_1_3_s3 at *; simp_all; done)
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1])

theorem trace_post_Status_3_1_5_1_3_s3 : ∀ (i : L0_3_1_5_1_3_s3.Input) (o : L0_3_1_5_1_3_s3.Output), L0_3_1_5_1_3_s3.Spec.pre i → Status_post_3_1_5_1_3_s3 i o → L0_3_1_5_1_3_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; done)
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; omega)
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; decide)
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1]; grind)
  | (unfold Status_pre_3_1_5_1_3_s3 Status_post_3_1_5_1_3_s3 at *; simp_all; done)
  | (simp_all [Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3, L0_3_1_5_1_3_s3.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1])

theorem trace_pre_Status_3_1_6_3_s1 : ∀ i : L0_3_1_6_3_s1.Input, L0_3_1_6_3_s1.Spec.pre i → Status_pre_3_1_6_3_s1 i := by
  intros
  first
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3]; done)
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3]; omega)
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3]; decide)
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3]; grind)
  | (unfold Status_pre_3_1_6_3_s1 Status_post_3_1_6_3_s1 at *; simp_all; done)
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3])

theorem trace_post_Status_3_1_6_3_s1 : ∀ (i : L0_3_1_6_3_s1.Input) (o : L0_3_1_6_3_s1.Output), L0_3_1_6_3_s1.Spec.pre i → Status_post_3_1_6_3_s1 i o → L0_3_1_6_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3]; done)
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3]; omega)
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3]; decide)
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3]; grind)
  | (unfold Status_pre_3_1_6_3_s1 Status_post_3_1_6_3_s1 at *; simp_all; done)
  | (simp_all [Status_pre_3_1_6_3_s1, Status_post_3_1_6_3_s1, L0_3_1_6_3_s1.Spec, Status_pre_3_1_4_1_3_s1, Status_post_3_1_4_1_3_s1, Status_pre_3_1_5_1_3_s3, Status_post_3_1_5_1_3_s3])

-- ===== component Thermostat =====

def Thermostat_pre_3_1_1_2_1_s1 (i : L0_3_1_1_2_1_s1.Input) : Prop := i.thermostats.Nodup ∧ i.thermostats.all (fun t => 0 < t.id)
def Thermostat_post_3_1_1_2_1_s1 (i : L0_3_1_1_2_1_s1.Input) (o : L0_3_1_1_2_1_s1.Output) : Prop := o.thermostats = i.thermostats ∧ ∀ t ∈ o.thermostats, 0 < t.id

def Thermostat_pre_3_1_1_2_3_s2 (i : L0_3_1_1_2_3_s2.Input) : Prop := i.thermostats.Nodup ∧ i.thermostats.all (fun t => t.id ≠ 0)
def Thermostat_post_3_1_1_2_3_s2 (i : L0_3_1_1_2_3_s2.Input) (o : L0_3_1_1_2_3_s2.Output) : Prop := o.initialized = true

/-- Component Thermostat: owns 3.1.1.2.1/S1, 3.1.1.2.3/S2. -/
def ThermostatContract : Contract RequestSysMsg RequestSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_1_s1 i => Thermostat_pre_3_1_1_2_1_s1 i
    | .req_3_1_1_2_3_s2 i => Thermostat_pre_3_1_1_2_3_s2 i
    | .req_3_1_1_3_1_s1 i => L0_3_1_1_3_1_s1.Spec.pre i
    | .req_3_1_1_3_3_s1 i => L0_3_1_1_3_3_s1.Spec.pre i
    | .req_3_1_10_3_s3 i => L0_3_1_10_3_s3.Spec.pre i
    | .req_3_1_3_3_s1 i => L0_3_1_3_3_s1.Spec.pre i
    | .req_3_1_3_3_s3 i => L0_3_1_3_3_s3.Spec.pre i
    | .req_3_1_4_1_1_s1 i => L0_3_1_4_1_1_s1.Spec.pre i
    | .req_3_1_4_1_3_s1 i => L0_3_1_4_1_3_s1.Spec.pre i
    | .req_3_1_5_1_1_s2 i => L0_3_1_5_1_1_s2.Spec.pre i
    | .req_3_1_5_1_3_s3 i => L0_3_1_5_1_3_s3.Spec.pre i
    | .req_3_1_5_1_3_s4 i => L0_3_1_5_1_3_s4.Spec.pre i
    | .req_3_1_5_1_3_s5 i => L0_3_1_5_1_3_s5.Spec.pre i
    | .req_3_1_6_3_s1 i => L0_3_1_6_3_s1.Spec.pre i
    | .req_3_1_6_3_s5 i => L0_3_1_6_3_s5.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_1_1_2_1_s1 i => ∃ o, m' = .res_3_1_1_2_1_s1 o ∧ Thermostat_post_3_1_1_2_1_s1 i o
    | .req_3_1_1_2_3_s2 i => ∃ o, m' = .res_3_1_1_2_3_s2 o ∧ Thermostat_post_3_1_1_2_3_s2 i o
    | _ => m' = m

theorem trace_pre_Thermostat_3_1_1_2_1_s1 : ∀ i : L0_3_1_1_2_1_s1.Input, L0_3_1_1_2_1_s1.Spec.pre i → Thermostat_pre_3_1_1_2_1_s1 i := by
  intros
  first
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2]; done)
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2]; omega)
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2]; decide)
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2]; grind)
  | (unfold Thermostat_pre_3_1_1_2_1_s1 Thermostat_post_3_1_1_2_1_s1 at *; simp_all; done)
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2])

theorem trace_post_Thermostat_3_1_1_2_1_s1 : ∀ (i : L0_3_1_1_2_1_s1.Input) (o : L0_3_1_1_2_1_s1.Output), L0_3_1_1_2_1_s1.Spec.pre i → Thermostat_post_3_1_1_2_1_s1 i o → L0_3_1_1_2_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2]; done)
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2]; omega)
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2]; decide)
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2]; grind)
  | (unfold Thermostat_pre_3_1_1_2_1_s1 Thermostat_post_3_1_1_2_1_s1 at *; simp_all; done)
  | (simp_all [Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1, L0_3_1_1_2_1_s1.Spec, Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2])

theorem trace_pre_Thermostat_3_1_1_2_3_s2 : ∀ i : L0_3_1_1_2_3_s2.Input, L0_3_1_1_2_3_s2.Spec.pre i → Thermostat_pre_3_1_1_2_3_s2 i := by
  intros
  first
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1]; done)
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1]; omega)
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1]; decide)
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1]; grind)
  | (unfold Thermostat_pre_3_1_1_2_3_s2 Thermostat_post_3_1_1_2_3_s2 at *; simp_all; done)
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1])

theorem trace_post_Thermostat_3_1_1_2_3_s2 : ∀ (i : L0_3_1_1_2_3_s2.Input) (o : L0_3_1_1_2_3_s2.Output), L0_3_1_1_2_3_s2.Spec.pre i → Thermostat_post_3_1_1_2_3_s2 i o → L0_3_1_1_2_3_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1]; done)
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1]; omega)
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1]; decide)
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1]; grind)
  | (unfold Thermostat_pre_3_1_1_2_3_s2 Thermostat_post_3_1_1_2_3_s2 at *; simp_all; done)
  | (simp_all [Thermostat_pre_3_1_1_2_3_s2, Thermostat_post_3_1_1_2_3_s2, L0_3_1_1_2_3_s2.Spec, Thermostat_pre_3_1_1_2_1_s1, Thermostat_post_3_1_1_2_1_s1])

theorem po1_Event_Request : Contract.Compatible EventContract RequestContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_1_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_1_s1 o => cases hpost; exact trivial
  | req_3_1_1_2_3_s2 i => cases hpost; exact hpre
  | res_3_1_1_2_3_s2 o => cases hpost; exact trivial
  | req_3_1_1_3_1_s1 i => cases hpost; exact trace_pre_Request_3_1_1_3_1_s1 i hpre
  | res_3_1_1_3_1_s1 o => cases hpost; exact trivial
  | req_3_1_1_3_3_s1 i => cases hpost; exact trace_pre_Request_3_1_1_3_3_s1 i hpre
  | res_3_1_1_3_3_s1 o => cases hpost; exact trivial
  | req_3_1_10_3_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_10_3_s3 o => cases hpost; exact trivial
  | req_3_1_3_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_3_s3 o => cases hpost; exact trivial
  | req_3_1_4_1_1_s1 i => cases hpost; exact hpre
  | res_3_1_4_1_1_s1 o => cases hpost; exact trivial
  | req_3_1_4_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_4_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_5_1_1_s2 i => cases hpost; exact trace_pre_Request_3_1_5_1_1_s2 i hpre
  | res_3_1_5_1_1_s2 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_5_1_3_s3 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s4 i => cases hpost; exact trace_pre_Request_3_1_5_1_3_s4 i hpre
  | res_3_1_5_1_3_s4 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s5 i => cases hpost; exact trace_pre_Request_3_1_5_1_3_s5 i hpre
  | res_3_1_5_1_3_s5 o => cases hpost; exact trivial
  | req_3_1_6_3_s1 i => cases hpost; exact hpre
  | res_3_1_6_3_s1 o => cases hpost; exact trivial
  | req_3_1_6_3_s5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_6_3_s5 o => cases hpost; exact trivial

theorem po1_Request_Temperature : Contract.Compatible RequestContract TemperatureContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_1_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_1_s1 o => cases hpost; exact trivial
  | req_3_1_1_2_3_s2 i => cases hpost; exact hpre
  | res_3_1_1_2_3_s2 o => cases hpost; exact trivial
  | req_3_1_1_3_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_1_3_1_s1 o => cases hpost; exact trivial
  | req_3_1_1_3_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_1_3_3_s1 o => cases hpost; exact trivial
  | req_3_1_10_3_s3 i => cases hpost; exact hpre
  | res_3_1_10_3_s3 o => cases hpost; exact trivial
  | req_3_1_3_3_s1 i => cases hpost; exact trace_pre_Temperature_3_1_3_3_s1 i hpre
  | res_3_1_3_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_3_s3 i => cases hpost; exact trace_pre_Temperature_3_1_3_3_s3 i hpre
  | res_3_1_3_3_s3 o => cases hpost; exact trivial
  | req_3_1_4_1_1_s1 i => cases hpost; exact trace_pre_Temperature_3_1_4_1_1_s1 i hpre
  | res_3_1_4_1_1_s1 o => cases hpost; exact trivial
  | req_3_1_4_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_4_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_5_1_1_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_5_1_1_s2 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_5_1_3_s3 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_5_1_3_s4 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_5_1_3_s5 o => cases hpost; exact trivial
  | req_3_1_6_3_s1 i => cases hpost; exact hpre
  | res_3_1_6_3_s1 o => cases hpost; exact trivial
  | req_3_1_6_3_s5 i => cases hpost; exact hpre
  | res_3_1_6_3_s5 o => cases hpost; exact trivial

theorem po1_Temperature_Status : Contract.Compatible TemperatureContract StatusContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_1_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_1_s1 o => cases hpost; exact trivial
  | req_3_1_1_2_3_s2 i => cases hpost; exact hpre
  | res_3_1_1_2_3_s2 o => cases hpost; exact trivial
  | req_3_1_1_3_1_s1 i => cases hpost; exact hpre
  | res_3_1_1_3_1_s1 o => cases hpost; exact trivial
  | req_3_1_1_3_3_s1 i => cases hpost; exact hpre
  | res_3_1_1_3_3_s1 o => cases hpost; exact trivial
  | req_3_1_10_3_s3 i => cases hpost; exact hpre
  | res_3_1_10_3_s3 o => cases hpost; exact trivial
  | req_3_1_3_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_3_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_3_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_3_3_s3 o => cases hpost; exact trivial
  | req_3_1_4_1_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_4_1_1_s1 o => cases hpost; exact trivial
  | req_3_1_4_1_3_s1 i => cases hpost; exact trace_pre_Status_3_1_4_1_3_s1 i hpre
  | res_3_1_4_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_5_1_1_s2 i => cases hpost; exact hpre
  | res_3_1_5_1_1_s2 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s3 i => cases hpost; exact trace_pre_Status_3_1_5_1_3_s3 i hpre
  | res_3_1_5_1_3_s3 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s4 i => cases hpost; exact hpre
  | res_3_1_5_1_3_s4 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s5 i => cases hpost; exact hpre
  | res_3_1_5_1_3_s5 o => cases hpost; exact trivial
  | req_3_1_6_3_s1 i => cases hpost; exact trace_pre_Status_3_1_6_3_s1 i hpre
  | res_3_1_6_3_s1 o => cases hpost; exact trivial
  | req_3_1_6_3_s5 i => cases hpost; exact hpre
  | res_3_1_6_3_s5 o => cases hpost; exact trivial

theorem po1_Status_Thermostat : Contract.Compatible StatusContract ThermostatContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_1_s1 i => cases hpost; exact trace_pre_Thermostat_3_1_1_2_1_s1 i hpre
  | res_3_1_1_2_1_s1 o => cases hpost; exact trivial
  | req_3_1_1_2_3_s2 i => cases hpost; exact trace_pre_Thermostat_3_1_1_2_3_s2 i hpre
  | res_3_1_1_2_3_s2 o => cases hpost; exact trivial
  | req_3_1_1_3_1_s1 i => cases hpost; exact hpre
  | res_3_1_1_3_1_s1 o => cases hpost; exact trivial
  | req_3_1_1_3_3_s1 i => cases hpost; exact hpre
  | res_3_1_1_3_3_s1 o => cases hpost; exact trivial
  | req_3_1_10_3_s3 i => cases hpost; exact hpre
  | res_3_1_10_3_s3 o => cases hpost; exact trivial
  | req_3_1_3_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_3_s3 o => cases hpost; exact trivial
  | req_3_1_4_1_1_s1 i => cases hpost; exact hpre
  | res_3_1_4_1_1_s1 o => cases hpost; exact trivial
  | req_3_1_4_1_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_4_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_5_1_1_s2 i => cases hpost; exact hpre
  | res_3_1_5_1_1_s2 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_5_1_3_s3 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s4 i => cases hpost; exact hpre
  | res_3_1_5_1_3_s4 o => cases hpost; exact trivial
  | req_3_1_5_1_3_s5 i => cases hpost; exact hpre
  | res_3_1_5_1_3_s5 o => cases hpost; exact trivial
  | req_3_1_6_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_6_3_s1 o => cases hpost; exact trivial
  | req_3_1_6_3_s5 i => cases hpost; exact hpre
  | res_3_1_6_3_s5 o => cases hpost; exact trivial

theorem po2_RequestSys : Contract.Refines (((((EventContract).seq RequestContract).seq TemperatureContract).seq StatusContract).seq ThermostatContract) RequestSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_3_1_1_2_1_s1 i => exact h
    | res_3_1_1_2_1_s1 o => cases h
    | req_3_1_1_2_3_s2 i => exact h
    | res_3_1_1_2_3_s2 o => cases h
    | req_3_1_1_3_1_s1 i => exact h
    | res_3_1_1_3_1_s1 o => cases h
    | req_3_1_1_3_3_s1 i => exact h
    | res_3_1_1_3_3_s1 o => cases h
    | req_3_1_10_3_s3 i => exact trace_pre_Event_3_1_10_3_s3 i h
    | res_3_1_10_3_s3 o => cases h
    | req_3_1_3_3_s1 i => exact h
    | res_3_1_3_3_s1 o => cases h
    | req_3_1_3_3_s3 i => exact h
    | res_3_1_3_3_s3 o => cases h
    | req_3_1_4_1_1_s1 i => exact h
    | res_3_1_4_1_1_s1 o => cases h
    | req_3_1_4_1_3_s1 i => exact h
    | res_3_1_4_1_3_s1 o => cases h
    | req_3_1_5_1_1_s2 i => exact h
    | res_3_1_5_1_1_s2 o => cases h
    | req_3_1_5_1_3_s3 i => exact h
    | res_3_1_5_1_3_s3 o => cases h
    | req_3_1_5_1_3_s4 i => exact h
    | res_3_1_5_1_3_s4 o => cases h
    | req_3_1_5_1_3_s5 i => exact h
    | res_3_1_5_1_3_s5 o => cases h
    | req_3_1_6_3_s1 i => exact h
    | res_3_1_6_3_s1 o => cases h
    | req_3_1_6_3_s5 i => exact trace_pre_Event_3_1_6_3_s5 i h
    | res_3_1_6_3_s5 o => cases h
  · intro m z hpre h
    obtain ⟨y4, ⟨y3, ⟨y2, ⟨y1, h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
    cases m with
    | req_3_1_1_2_1_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5
      exact Exists.intro _ ⟨rfl, trace_post_Thermostat_3_1_1_2_1_s1 i o hpre h5⟩
    | res_3_1_1_2_1_s1 o => cases hpre
    | req_3_1_1_2_3_s2 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5
      exact Exists.intro _ ⟨rfl, trace_post_Thermostat_3_1_1_2_3_s2 i o hpre h5⟩
    | res_3_1_1_2_3_s2 o => cases hpre
    | req_3_1_1_3_1_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Request_3_1_1_3_1_s1 i o hpre h2⟩
    | res_3_1_1_3_1_s1 o => cases hpre
    | req_3_1_1_3_3_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Request_3_1_1_3_3_s1 i o hpre h2⟩
    | res_3_1_1_3_3_s1 o => cases hpre
    | req_3_1_10_3_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Event_3_1_10_3_s3 i o hpre h1⟩
    | res_3_1_10_3_s3 o => cases hpre
    | req_3_1_3_3_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Temperature_3_1_3_3_s1 i o hpre h3⟩
    | res_3_1_3_3_s1 o => cases hpre
    | req_3_1_3_3_s3 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Temperature_3_1_3_3_s3 i o hpre h3⟩
    | res_3_1_3_3_s3 o => cases hpre
    | req_3_1_4_1_1_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Temperature_3_1_4_1_1_s1 i o hpre h3⟩
    | res_3_1_4_1_1_s1 o => cases hpre
    | req_3_1_4_1_3_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Status_3_1_4_1_3_s1 i o hpre h4⟩
    | res_3_1_4_1_3_s1 o => cases hpre
    | req_3_1_5_1_1_s2 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Request_3_1_5_1_1_s2 i o hpre h2⟩
    | res_3_1_5_1_1_s2 o => cases hpre
    | req_3_1_5_1_3_s3 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Status_3_1_5_1_3_s3 i o hpre h4⟩
    | res_3_1_5_1_3_s3 o => cases hpre
    | req_3_1_5_1_3_s4 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Request_3_1_5_1_3_s4 i o hpre h2⟩
    | res_3_1_5_1_3_s4 o => cases hpre
    | req_3_1_5_1_3_s5 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Request_3_1_5_1_3_s5 i o hpre h2⟩
    | res_3_1_5_1_3_s5 o => cases hpre
    | req_3_1_6_3_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Status_3_1_6_3_s1 i o hpre h4⟩
    | res_3_1_6_3_s1 o => cases hpre
    | req_3_1_6_3_s5 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Event_3_1_6_3_s5 i o hpre h1⟩
    | res_3_1_6_3_s5 o => cases hpre

theorem system_sound_RequestSys {f1 : RequestSysMsg → RequestSysMsg} {f2 : RequestSysMsg → RequestSysMsg} {f3 : RequestSysMsg → RequestSysMsg} {f4 : RequestSysMsg → RequestSysMsg} {f5 : RequestSysMsg → RequestSysMsg}
    (h1 : EventContract.Satisfies f1)
    (h2 : RequestContract.Satisfies f2)
    (h3 : TemperatureContract.Satisfies f3)
    (h4 : StatusContract.Satisfies f4)
    (h5 : ThermostatContract.Satisfies f5) :
    RequestSysSystemSpec.Satisfies (f5 ∘ (f4 ∘ (f3 ∘ (f2 ∘ f1)))) :=
  Contract.system_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_Event_Request po1_Request_Temperature) po1_Temperature_Status) po1_Status_Thermostat) po2_RequestSys (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq po1_Event_Request po1_Request_Temperature) po1_Temperature_Status) (Contract.seq_sound (Contract.compat_seq po1_Event_Request po1_Request_Temperature) (Contract.seq_sound po1_Event_Request h1 h2) h3) h4) h5
