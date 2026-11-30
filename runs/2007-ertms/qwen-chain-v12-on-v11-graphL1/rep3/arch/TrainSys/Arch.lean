import ContractForge
open ContractForge

-- L1 architecture of TrainSys (generated; statements by the harness)

-- locked context sha e92d9820d46f; chain: Location → OverrideControl → Speed → SpeedProfile → Train

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_3_10_1_6
-- 3.10.1.6
structure Input where
  nationalValues : String
  deriving DecidableEq, Repr

structure Output where
  nationalValues : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.nationalValues = i.nationalValues ∧
                     (o.nationalValues ≠ i.nationalValues → False)
end L0_3_10_1_6

namespace L0_4_1_1_5
-- 4.1.1.5
structure SpeedProfile where
  category : String
  speeds   : List Nat
  deriving DecidableEq, Repr

structure Input where
  profiles : List SpeedProfile
  deriving DecidableEq, Repr

structure Output where
  selected : SpeedProfile
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.profiles.Nodup
  post := fun i o => o.selected.category = (i.profiles.map (fun p => p.category)).headD ""
                    ∧ o.selected.speeds = (i.profiles.map (fun p => p.speeds)).headD []
end L0_4_1_1_5

namespace L0_4_1_2_11
-- 4.1.2.11
structure Train where
  id   : Nat
  model: String
  deriving DecidableEq, Repr

structure DriverData where
  id   : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  trains     : List Train
  drivers    : List DriverData
  selectedTrain : Option Train
  deriving DecidableEq, Repr

structure Output where
  trains     : List Train
  drivers    : List DriverData
  selectedTrain : Option Train
  confirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedTrain.isSome
  post := fun i o => o.confirmed = true ∧
                     o.selectedTrain = i.selectedTrain ∧
                     o.trains = i.trains ∧
                     o.drivers = i.drivers
end L0_4_1_2_11

namespace L0_4_1_2_14b
-- 4.1.2.14b
structure Driver where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Journey where
  trainNumber : Nat
  drivers : List Driver
  currentDriverId : Nat
  deriving DecidableEq, Repr

structure Input where
  trainNumber : Nat
  currentDriverId : Nat
  newDriverId : Nat
  drivers : List Driver
  deriving DecidableEq, Repr

structure Output where
  trainNumber : Nat
  currentDriverId : Nat
  newDriverId : Nat
  drivers : List Driver
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ 0 ∧ 0 < i.currentDriverId ∧ 0 < i.newDriverId
  post := fun i o => o.trainNumber = i.trainNumber ∧
                     o.currentDriverId = i.newDriverId ∧
                     o.newDriverId = i.newDriverId ∧
                     (∃ d ∈ o.drivers, d.id = i.newDriverId) ∧
                     (o.drivers.Nodup)
end L0_4_1_2_14b

namespace L0_4_1_3_2d
-- 4.1.3.2d
structure Input where
  permissionReceived : Bool
  deriving DecidableEq, Repr

structure Output where
  indicatedToDriver : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.permissionReceived
  post := fun i o => o.indicatedToDriver = i.permissionReceived
end L0_4_1_3_2d

namespace L0_4_1_4_1
-- 4.1.4.1
structure Input where
  driverSelection : Bool
  trackToTrain    : Bool
  deriving DecidableEq, Repr

structure Output where
  partialSupervision : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverSelection ∨ i.trackToTrain
  post := fun i o => (o.partialSupervision = true ↔ (i.driverSelection ∨ i.trackToTrain)) ∧
                     (o.partialSupervision = i.driverSelection ∨ o.partialSupervision = i.trackToTrain)
end L0_4_1_4_1

namespace L0_4_1_8_5
-- 4.1.8.5
structure Input where
  currentStatus : String
  newStatus     : String
  deriving DecidableEq, Repr

structure Output where
  switched      : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentStatus ≠ "" ∧ i.newStatus ≠ ""
  post := fun i o => o.switched = true ↔
    (i.currentStatus = "Fitted" ∧ i.newStatus = "Unfitted") ∨
    (i.currentStatus = "Unfitted" ∧ i.newStatus = "Fitted")
end L0_4_1_8_5

namespace L0_4_2_3_6b
-- 4.2.3.6b
structure Input where
  ceilingSpeed : Nat
  supervisedSpeed : Nat
  deriving DecidableEq, Repr

structure Output where
  dmiDisplay : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.ceilingSpeed
  post := fun i o => (o.dmiDisplay = true ↔ i.supervisedSpeed = i.ceilingSpeed) ∧
                     (o.dmiDisplay = false → i.supervisedSpeed ≠ i.ceilingSpeed)
end L0_4_2_3_6b

namespace L0_4_2_3_6c
-- 4.2.3.6c
structure Input where
  targetDistance : Option Nat
  deriving DecidableEq, Repr

structure Output where
  targetDistance : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.targetDistance = i.targetDistance
end L0_4_2_3_6c

namespace L0_4_3_10_7
-- 4.3.10.7
structure Input where
  level : Nat
  operational_status : String
  shunting_confirmation : Bool
  national_train_control_data : String
  actual_speed : Nat
  full_service_brake : Bool
  emergency_brake : Bool
  train_trip_function : Bool
  override_control : Bool
  route_suitability_function : Bool
  isolation_of_ets : Bool
  data_entered : String
  data_received : String
  data_indicated : String
  deriving DecidableEq, Repr

structure Output where
  level : Nat
  operational_status : String
  shunting_confirmation : Bool
  national_train_control_data : String
  actual_speed : Nat
  full_service_brake : Bool
  emergency_brake : Bool
  train_trip_function : Bool
  override_control : Bool
  route_suitability_function : Bool
  isolation_of_ets : Bool
  data_entered : String
  data_received : String
  data_indicated : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => 
    (o.level = i.level ↔ i.level ≠ 0) ∧
    (o.operational_status = i.operational_status ↔ i.operational_status ≠ "normal") ∧
    o.shunting_confirmation = i.shunting_confirmation ∧
    o.national_train_control_data = i.national_train_control_data ∧
    (o.actual_speed = i.actual_speed ↔ i.actual_speed ≠ 0) ∧
    o.full_service_brake = i.full_service_brake ∧
    o.emergency_brake = i.emergency_brake ∧
    o.train_trip_function = i.train_trip_function ∧
    o.override_control = i.override_control ∧
    o.route_suitability_function = i.route_suitability_function ∧
    o.isolation_of_ets = i.isolation_of_ets ∧
    o.data_entered = i.data_entered ∧
    o.data_received = i.data_received ∧
    o.data_indicated = i.data_indicated
end L0_4_3_10_7

namespace L0_4_3_2_7
-- 4.3.2.7
structure Input where
  currentSpeed : Nat
  targetSpeed  : Nat
  brakeApplied : Bool
  dangerPoint  : Nat
  emergencyBrakeApplied : Bool
  deriving DecidableEq, Repr

structure Output where
  stopped : Bool
  stoppingPoint : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.brakeApplied = false
  post := fun i o => (o.stopped = true ↔
    i.brakeApplied = true ∧ i.currentSpeed ≤ i.dangerPoint) ∧
                     (o.stopped = false →
                      o.stoppingPoint = i.dangerPoint + 1 - (i.currentSpeed - i.targetSpeed)) ∧
                     (i.emergencyBrakeApplied = true →
                      o.stopped = false)
end L0_4_3_2_7

namespace L0_4_3_3_2d
-- 4.3.3.2d
structure Input where
  distanceToDangerPoint : Nat
  maxDecelerationRate   : Nat
  initialSpeed          : Nat
  deriving DecidableEq, Repr

structure Output where
  releaseSpeed : Nat
  shallStopBeforeDanger : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.distanceToDangerPoint ∧ 0 < i.maxDecelerationRate ∧ 0 < i.initialSpeed
  post := fun i o => o.shallStopBeforeDanger ↔
    (o.releaseSpeed = 0 ∧ i.initialSpeed ≤ i.maxDecelerationRate * i.distanceToDangerPoint) ∨
    (o.releaseSpeed > 0 ∧
     (o.releaseSpeed ≤ i.initialSpeed ∧
      (o.releaseSpeed + (i.distanceToDangerPoint * i.maxDecelerationRate) / 2) ≤ i.initialSpeed))
end L0_4_3_3_2d

namespace L0_4_3_3_3
-- 4.3.3.3
structure Input where
  distanceToDangerPoint : Nat
  timeSinceStationary   : Nat
  releaseSpeedThreshold : Nat
  isStationaryOrAfterThreshold : Bool
  deriving DecidableEq, Repr

structure Output where
  releaseSpeed : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.timeSinceStationary ≥ i.releaseSpeedThreshold
  post := fun i o => (o.releaseSpeed = 0 ↔ i.timeSinceStationary < i.releaseSpeedThreshold) ∧
                     (o.releaseSpeed > 0 ↔ i.timeSinceStationary ≥ i.releaseSpeedThreshold ∧ i.distanceToDangerPoint > 0 ∧ i.isStationaryOrAfterThreshold)
end L0_4_3_3_3

namespace L0_4_3_4_2
-- 4.3.4.2
structure Input where
  trainLocation : Nat -- location of the train in some unit (e.g., meters)
  deriving DecidableEq, Repr

structure Output where
  transmitted : Bool
  location    : Nat -- location of the train, possibly updated
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true -- no assumptions on the input
  post := fun i o => o.transmitted = true ∧
                     (o.location = i.trainLocation ↔ 0 ≤ i.trainLocation)
end L0_4_3_4_2

namespace L0_4_4_7_1
-- 4.4.7.1
structure Input where
  speedLimit : Nat
  distance   : Nat
  deriving DecidableEq, Repr

structure Output where
  speed : Nat
  distanceTraveled : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.speedLimit ∧ 0 < i.distance
  post := fun i o => (o.speed = i.speedLimit ∧
                      o.distanceTraveled = i.distance) ↔
                 (0 < i.speedLimit ∧ 0 < i.distance)
end L0_4_4_7_1

namespace L0_4_5_2_2a
-- 4.5.2.2a
structure OverrideControl where
  id : Nat
  permission : String
  deriving DecidableEq, Repr

structure Input where
  overrideControls : List OverrideControl
  permissionReceived : String
  deriving DecidableEq, Repr

structure Output where
  selectedControl : OverrideControl
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.overrideControls.Nodup ∧ i.permissionReceived ≠ ""
  post := fun i o => o.selectedControl.permission = i.permissionReceived ∧
                     ∃ c ∈ i.overrideControls, c.permission = i.permissionReceived ∧
                     o.selectedControl = c
end L0_4_5_2_2a

namespace L0_4_5_2_5b
-- 4.5.2.5b
structure Input where
  speed : Nat
  deriving DecidableEq, Repr

structure Output where
  speedVisible : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.speed = 0
  post := fun i o => o.speedVisible = false
end L0_4_5_2_5b

namespace L0_4_6_4_7
-- 4.6.4.7
structure Train where
  id : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  trains : List Train
  deriving DecidableEq, Repr

structure Output where
  trains : List Train
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trains.Nodup
  post := fun i o => o.trains = i.trains ∧
                     (∀ t ∈ o.trains, t.status = "emergency brake" ↔
                      ∃ t' ∈ i.trains, t'.id = t.id ∧ t'.status = "emergency stop")
end L0_4_6_4_7

namespace L0_4_8_10_1
-- 4.8.10.1
structure Input where
  brakeType : String
  inhibited : Bool
  deriving DecidableEq, Repr

structure Output where
  brakeType : String
  inhibited : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.brakeType ∈ ["Regenerative brake", "Eddy current brake", "Magnetic shoe brake"]
  post := fun i o => o.brakeType = i.brakeType ∧ o.inhibited = i.inhibited
end L0_4_8_10_1

/-- Messages of TrainSys: a request to and a response from each operation. -/
inductive TrainSysMsg where
  | req_3_10_1_6 (i : L0_3_10_1_6.Input)
  | res_3_10_1_6 (o : L0_3_10_1_6.Output)
  | req_4_1_1_5 (i : L0_4_1_1_5.Input)
  | res_4_1_1_5 (o : L0_4_1_1_5.Output)
  | req_4_1_2_11 (i : L0_4_1_2_11.Input)
  | res_4_1_2_11 (o : L0_4_1_2_11.Output)
  | req_4_1_2_14b (i : L0_4_1_2_14b.Input)
  | res_4_1_2_14b (o : L0_4_1_2_14b.Output)
  | req_4_1_3_2d (i : L0_4_1_3_2d.Input)
  | res_4_1_3_2d (o : L0_4_1_3_2d.Output)
  | req_4_1_4_1 (i : L0_4_1_4_1.Input)
  | res_4_1_4_1 (o : L0_4_1_4_1.Output)
  | req_4_1_8_5 (i : L0_4_1_8_5.Input)
  | res_4_1_8_5 (o : L0_4_1_8_5.Output)
  | req_4_2_3_6b (i : L0_4_2_3_6b.Input)
  | res_4_2_3_6b (o : L0_4_2_3_6b.Output)
  | req_4_2_3_6c (i : L0_4_2_3_6c.Input)
  | res_4_2_3_6c (o : L0_4_2_3_6c.Output)
  | req_4_3_10_7 (i : L0_4_3_10_7.Input)
  | res_4_3_10_7 (o : L0_4_3_10_7.Output)
  | req_4_3_2_7 (i : L0_4_3_2_7.Input)
  | res_4_3_2_7 (o : L0_4_3_2_7.Output)
  | req_4_3_3_2d (i : L0_4_3_3_2d.Input)
  | res_4_3_3_2d (o : L0_4_3_3_2d.Output)
  | req_4_3_3_3 (i : L0_4_3_3_3.Input)
  | res_4_3_3_3 (o : L0_4_3_3_3.Output)
  | req_4_3_4_2 (i : L0_4_3_4_2.Input)
  | res_4_3_4_2 (o : L0_4_3_4_2.Output)
  | req_4_4_7_1 (i : L0_4_4_7_1.Input)
  | res_4_4_7_1 (o : L0_4_4_7_1.Output)
  | req_4_5_2_2a (i : L0_4_5_2_2a.Input)
  | res_4_5_2_2a (o : L0_4_5_2_2a.Output)
  | req_4_5_2_5b (i : L0_4_5_2_5b.Input)
  | res_4_5_2_5b (o : L0_4_5_2_5b.Output)
  | req_4_6_4_7 (i : L0_4_6_4_7.Input)
  | res_4_6_4_7 (o : L0_4_6_4_7.Output)
  | req_4_8_10_1 (i : L0_4_8_10_1.Input)
  | res_4_8_10_1 (o : L0_4_8_10_1.Output)

/-- The system spec of TrainSys: every L0 spec of the group, one case per operation. -/
def TrainSysSystemSpec : Contract TrainSysMsg TrainSysMsg where
  pre := fun m => match m with
    | .req_3_10_1_6 i => L0_3_10_1_6.Spec.pre i
    | .req_4_1_1_5 i => L0_4_1_1_5.Spec.pre i
    | .req_4_1_2_11 i => L0_4_1_2_11.Spec.pre i
    | .req_4_1_2_14b i => L0_4_1_2_14b.Spec.pre i
    | .req_4_1_3_2d i => L0_4_1_3_2d.Spec.pre i
    | .req_4_1_4_1 i => L0_4_1_4_1.Spec.pre i
    | .req_4_1_8_5 i => L0_4_1_8_5.Spec.pre i
    | .req_4_2_3_6b i => L0_4_2_3_6b.Spec.pre i
    | .req_4_2_3_6c i => L0_4_2_3_6c.Spec.pre i
    | .req_4_3_10_7 i => L0_4_3_10_7.Spec.pre i
    | .req_4_3_2_7 i => L0_4_3_2_7.Spec.pre i
    | .req_4_3_3_2d i => L0_4_3_3_2d.Spec.pre i
    | .req_4_3_3_3 i => L0_4_3_3_3.Spec.pre i
    | .req_4_3_4_2 i => L0_4_3_4_2.Spec.pre i
    | .req_4_4_7_1 i => L0_4_4_7_1.Spec.pre i
    | .req_4_5_2_2a i => L0_4_5_2_2a.Spec.pre i
    | .req_4_5_2_5b i => L0_4_5_2_5b.Spec.pre i
    | .req_4_6_4_7 i => L0_4_6_4_7.Spec.pre i
    | .req_4_8_10_1 i => L0_4_8_10_1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_3_10_1_6 i => ∃ o, m' = .res_3_10_1_6 o ∧ L0_3_10_1_6.Spec.post i o
    | .req_4_1_1_5 i => ∃ o, m' = .res_4_1_1_5 o ∧ L0_4_1_1_5.Spec.post i o
    | .req_4_1_2_11 i => ∃ o, m' = .res_4_1_2_11 o ∧ L0_4_1_2_11.Spec.post i o
    | .req_4_1_2_14b i => ∃ o, m' = .res_4_1_2_14b o ∧ L0_4_1_2_14b.Spec.post i o
    | .req_4_1_3_2d i => ∃ o, m' = .res_4_1_3_2d o ∧ L0_4_1_3_2d.Spec.post i o
    | .req_4_1_4_1 i => ∃ o, m' = .res_4_1_4_1 o ∧ L0_4_1_4_1.Spec.post i o
    | .req_4_1_8_5 i => ∃ o, m' = .res_4_1_8_5 o ∧ L0_4_1_8_5.Spec.post i o
    | .req_4_2_3_6b i => ∃ o, m' = .res_4_2_3_6b o ∧ L0_4_2_3_6b.Spec.post i o
    | .req_4_2_3_6c i => ∃ o, m' = .res_4_2_3_6c o ∧ L0_4_2_3_6c.Spec.post i o
    | .req_4_3_10_7 i => ∃ o, m' = .res_4_3_10_7 o ∧ L0_4_3_10_7.Spec.post i o
    | .req_4_3_2_7 i => ∃ o, m' = .res_4_3_2_7 o ∧ L0_4_3_2_7.Spec.post i o
    | .req_4_3_3_2d i => ∃ o, m' = .res_4_3_3_2d o ∧ L0_4_3_3_2d.Spec.post i o
    | .req_4_3_3_3 i => ∃ o, m' = .res_4_3_3_3 o ∧ L0_4_3_3_3.Spec.post i o
    | .req_4_3_4_2 i => ∃ o, m' = .res_4_3_4_2 o ∧ L0_4_3_4_2.Spec.post i o
    | .req_4_4_7_1 i => ∃ o, m' = .res_4_4_7_1 o ∧ L0_4_4_7_1.Spec.post i o
    | .req_4_5_2_2a i => ∃ o, m' = .res_4_5_2_2a o ∧ L0_4_5_2_2a.Spec.post i o
    | .req_4_5_2_5b i => ∃ o, m' = .res_4_5_2_5b o ∧ L0_4_5_2_5b.Spec.post i o
    | .req_4_6_4_7 i => ∃ o, m' = .res_4_6_4_7 o ∧ L0_4_6_4_7.Spec.post i o
    | .req_4_8_10_1 i => ∃ o, m' = .res_4_8_10_1 o ∧ L0_4_8_10_1.Spec.post i o
    | _ => False

-- ===== component Location =====

def Location_pre_4_3_4_2 (i : L0_4_3_4_2.Input) : Prop := true
def Location_post_4_3_4_2 (i : L0_4_3_4_2.Input) (o : L0_4_3_4_2.Output) : Prop := o.transmitted = true ∧ (o.location = i.trainLocation ↔ 0 ≤ i.trainLocation)

def Location_pre_4_4_7_1 (i : L0_4_4_7_1.Input) : Prop := 0 < i.speedLimit ∧ 0 < i.distance
def Location_post_4_4_7_1 (i : L0_4_4_7_1.Input) (o : L0_4_4_7_1.Output) : Prop := 
  (o.speed = i.speedLimit ∧ o.distanceTraveled = i.distance) ↔ (0 < i.speedLimit ∧ 0 < i.distance)

/-- Component Location: owns 4.3.4.2, 4.4.7.1. -/
def LocationContract : Contract TrainSysMsg TrainSysMsg where
  pre := fun m => match m with
    | .req_3_10_1_6 i => L0_3_10_1_6.Spec.pre i
    | .req_4_1_1_5 i => L0_4_1_1_5.Spec.pre i
    | .req_4_1_2_11 i => L0_4_1_2_11.Spec.pre i
    | .req_4_1_2_14b i => L0_4_1_2_14b.Spec.pre i
    | .req_4_1_3_2d i => L0_4_1_3_2d.Spec.pre i
    | .req_4_1_4_1 i => L0_4_1_4_1.Spec.pre i
    | .req_4_1_8_5 i => L0_4_1_8_5.Spec.pre i
    | .req_4_2_3_6b i => L0_4_2_3_6b.Spec.pre i
    | .req_4_2_3_6c i => L0_4_2_3_6c.Spec.pre i
    | .req_4_3_10_7 i => L0_4_3_10_7.Spec.pre i
    | .req_4_3_2_7 i => L0_4_3_2_7.Spec.pre i
    | .req_4_3_3_2d i => L0_4_3_3_2d.Spec.pre i
    | .req_4_3_3_3 i => L0_4_3_3_3.Spec.pre i
    | .req_4_3_4_2 i => Location_pre_4_3_4_2 i
    | .req_4_4_7_1 i => Location_pre_4_4_7_1 i
    | .req_4_5_2_2a i => L0_4_5_2_2a.Spec.pre i
    | .req_4_5_2_5b i => L0_4_5_2_5b.Spec.pre i
    | .req_4_6_4_7 i => L0_4_6_4_7.Spec.pre i
    | .req_4_8_10_1 i => L0_4_8_10_1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_4_3_4_2 i => ∃ o, m' = .res_4_3_4_2 o ∧ Location_post_4_3_4_2 i o
    | .req_4_4_7_1 i => ∃ o, m' = .res_4_4_7_1 o ∧ Location_post_4_4_7_1 i o
    | _ => m' = m

theorem trace_pre_Location_4_3_4_2 : ∀ i : L0_4_3_4_2.Input, L0_4_3_4_2.Spec.pre i → Location_pre_4_3_4_2 i := by
  intros
  first
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1]; done)
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1]; omega)
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1]; decide)
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1]; grind)
  | (unfold Location_pre_4_3_4_2 Location_post_4_3_4_2 at *; simp_all; done)
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1])

theorem trace_post_Location_4_3_4_2 : ∀ (i : L0_4_3_4_2.Input) (o : L0_4_3_4_2.Output), L0_4_3_4_2.Spec.pre i → Location_post_4_3_4_2 i o → L0_4_3_4_2.Spec.post i o := by
  intros
  first
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1]; done)
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1]; omega)
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1]; decide)
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1]; grind)
  | (unfold Location_pre_4_3_4_2 Location_post_4_3_4_2 at *; simp_all; done)
  | (simp_all [Location_pre_4_3_4_2, Location_post_4_3_4_2, L0_4_3_4_2.Spec, Location_pre_4_4_7_1, Location_post_4_4_7_1])

theorem trace_pre_Location_4_4_7_1 : ∀ i : L0_4_4_7_1.Input, L0_4_4_7_1.Spec.pre i → Location_pre_4_4_7_1 i := by
  intros
  first
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2]; done)
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2]; omega)
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2]; decide)
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2]; grind)
  | (unfold Location_pre_4_4_7_1 Location_post_4_4_7_1 at *; simp_all; done)
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2])

theorem trace_post_Location_4_4_7_1 : ∀ (i : L0_4_4_7_1.Input) (o : L0_4_4_7_1.Output), L0_4_4_7_1.Spec.pre i → Location_post_4_4_7_1 i o → L0_4_4_7_1.Spec.post i o := by
  intros
  first
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2]; done)
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2]; omega)
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2]; decide)
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2]; grind)
  | (unfold Location_pre_4_4_7_1 Location_post_4_4_7_1 at *; simp_all; done)
  | (simp_all [Location_pre_4_4_7_1, Location_post_4_4_7_1, L0_4_4_7_1.Spec, Location_pre_4_3_4_2, Location_post_4_3_4_2])

-- ===== component OverrideControl =====

def OverrideControl_pre_3_10_1_6 (i : L0_3_10_1_6.Input) : Prop := True
def OverrideControl_post_3_10_1_6 (i : L0_3_10_1_6.Input) (o : L0_3_10_1_6.Output) : Prop := o.nationalValues = i.nationalValues ∧ (o.nationalValues ≠ i.nationalValues → False)

def OverrideControl_pre_4_1_3_2d (i : L0_4_1_3_2d.Input) : Prop := i.permissionReceived
def OverrideControl_post_4_1_3_2d (i : L0_4_1_3_2d.Input) (o : L0_4_1_3_2d.Output) : Prop := o.indicatedToDriver = i.permissionReceived

def OverrideControl_pre_4_3_10_7 (i : L0_4_3_10_7.Input) : Prop := True
def OverrideControl_post_4_3_10_7 (i : L0_4_3_10_7.Input) (o : L0_4_3_10_7.Output) : Prop := 
  (o.level = i.level ↔ i.level ≠ 0) ∧
  (o.operational_status = i.operational_status ↔ i.operational_status ≠ "normal") ∧
  o.shunting_confirmation = i.shunting_confirmation ∧
  o.national_train_control_data = i.national_train_control_data ∧
  (o.actual_speed = i.actual_speed ↔ i.actual_speed ≠ 0) ∧
  o.full_service_brake = i.full_service_brake ∧
  o.emergency_brake = i.emergency_brake ∧
  o.train_trip_function = i.train_trip_function ∧
  o.override_control = i.override_control ∧
  o.route_suitability_function = i.route_suitability_function ∧
  o.isolation_of_ets = i.isolation_of_ets ∧
  o.data_entered = i.data_entered ∧
  o.data_received = i.data_received ∧
  o.data_indicated = i.data_indicated

def OverrideControl_pre_4_5_2_2a (i : L0_4_5_2_2a.Input) : Prop := i.overrideControls.Nodup ∧ i.permissionReceived ≠ ""
def OverrideControl_post_4_5_2_2a (i : L0_4_5_2_2a.Input) (o : L0_4_5_2_2a.Output) : Prop := 
  o.selectedControl.permission = i.permissionReceived ∧ 
  ∃ c ∈ i.overrideControls, c.permission = i.permissionReceived ∧ 
  o.selectedControl = c

/-- Component OverrideControl: owns 3.10.1.6, 4.1.3.2d, 4.3.10.7, 4.5.2.2a. -/
def OverrideControlContract : Contract TrainSysMsg TrainSysMsg where
  pre := fun m => match m with
    | .req_3_10_1_6 i => OverrideControl_pre_3_10_1_6 i
    | .req_4_1_1_5 i => L0_4_1_1_5.Spec.pre i
    | .req_4_1_2_11 i => L0_4_1_2_11.Spec.pre i
    | .req_4_1_2_14b i => L0_4_1_2_14b.Spec.pre i
    | .req_4_1_3_2d i => OverrideControl_pre_4_1_3_2d i
    | .req_4_1_4_1 i => L0_4_1_4_1.Spec.pre i
    | .req_4_1_8_5 i => L0_4_1_8_5.Spec.pre i
    | .req_4_2_3_6b i => L0_4_2_3_6b.Spec.pre i
    | .req_4_2_3_6c i => L0_4_2_3_6c.Spec.pre i
    | .req_4_3_10_7 i => OverrideControl_pre_4_3_10_7 i
    | .req_4_3_2_7 i => L0_4_3_2_7.Spec.pre i
    | .req_4_3_3_2d i => L0_4_3_3_2d.Spec.pre i
    | .req_4_3_3_3 i => L0_4_3_3_3.Spec.pre i
    | .req_4_3_4_2 i => L0_4_3_4_2.Spec.pre i
    | .req_4_4_7_1 i => L0_4_4_7_1.Spec.pre i
    | .req_4_5_2_2a i => OverrideControl_pre_4_5_2_2a i
    | .req_4_5_2_5b i => L0_4_5_2_5b.Spec.pre i
    | .req_4_6_4_7 i => L0_4_6_4_7.Spec.pre i
    | .req_4_8_10_1 i => L0_4_8_10_1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_10_1_6 i => ∃ o, m' = .res_3_10_1_6 o ∧ OverrideControl_post_3_10_1_6 i o
    | .req_4_1_3_2d i => ∃ o, m' = .res_4_1_3_2d o ∧ OverrideControl_post_4_1_3_2d i o
    | .req_4_3_10_7 i => ∃ o, m' = .res_4_3_10_7 o ∧ OverrideControl_post_4_3_10_7 i o
    | .req_4_5_2_2a i => ∃ o, m' = .res_4_5_2_2a o ∧ OverrideControl_post_4_5_2_2a i o
    | _ => m' = m

theorem trace_pre_OverrideControl_3_10_1_6 : ∀ i : L0_3_10_1_6.Input, L0_3_10_1_6.Spec.pre i → OverrideControl_pre_3_10_1_6 i := by
  intros
  first
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; done)
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; omega)
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; decide)
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; grind)
  | (unfold OverrideControl_pre_3_10_1_6 OverrideControl_post_3_10_1_6 at *; simp_all; done)
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a])

theorem trace_post_OverrideControl_3_10_1_6 : ∀ (i : L0_3_10_1_6.Input) (o : L0_3_10_1_6.Output), L0_3_10_1_6.Spec.pre i → OverrideControl_post_3_10_1_6 i o → L0_3_10_1_6.Spec.post i o := by
  intros
  first
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; done)
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; omega)
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; decide)
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; grind)
  | (unfold OverrideControl_pre_3_10_1_6 OverrideControl_post_3_10_1_6 at *; simp_all; done)
  | (simp_all [OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, L0_3_10_1_6.Spec, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a])

theorem trace_pre_OverrideControl_4_1_3_2d : ∀ i : L0_4_1_3_2d.Input, L0_4_1_3_2d.Spec.pre i → OverrideControl_pre_4_1_3_2d i := by
  intros
  first
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; done)
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; omega)
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; decide)
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; grind)
  | (unfold OverrideControl_pre_4_1_3_2d OverrideControl_post_4_1_3_2d at *; simp_all; done)
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a])

theorem trace_post_OverrideControl_4_1_3_2d : ∀ (i : L0_4_1_3_2d.Input) (o : L0_4_1_3_2d.Output), L0_4_1_3_2d.Spec.pre i → OverrideControl_post_4_1_3_2d i o → L0_4_1_3_2d.Spec.post i o := by
  intros
  first
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; done)
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; omega)
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; decide)
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; grind)
  | (unfold OverrideControl_pre_4_1_3_2d OverrideControl_post_4_1_3_2d at *; simp_all; done)
  | (simp_all [OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, L0_4_1_3_2d.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a])

theorem trace_pre_OverrideControl_4_3_10_7 : ∀ i : L0_4_3_10_7.Input, L0_4_3_10_7.Spec.pre i → OverrideControl_pre_4_3_10_7 i := by
  intros
  first
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; done)
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; omega)
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; decide)
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; grind)
  | (unfold OverrideControl_pre_4_3_10_7 OverrideControl_post_4_3_10_7 at *; simp_all; done)
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a])

theorem trace_post_OverrideControl_4_3_10_7 : ∀ (i : L0_4_3_10_7.Input) (o : L0_4_3_10_7.Output), L0_4_3_10_7.Spec.pre i → OverrideControl_post_4_3_10_7 i o → L0_4_3_10_7.Spec.post i o := by
  intros
  first
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; done)
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; omega)
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; decide)
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a]; grind)
  | (unfold OverrideControl_pre_4_3_10_7 OverrideControl_post_4_3_10_7 at *; simp_all; done)
  | (simp_all [OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7, L0_4_3_10_7.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a])

theorem trace_pre_OverrideControl_4_5_2_2a : ∀ i : L0_4_5_2_2a.Input, L0_4_5_2_2a.Spec.pre i → OverrideControl_pre_4_5_2_2a i := by
  intros
  first
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7]; done)
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7]; omega)
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7]; decide)
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7]; grind)
  | (unfold OverrideControl_pre_4_5_2_2a OverrideControl_post_4_5_2_2a at *; simp_all; done)
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7])

theorem trace_post_OverrideControl_4_5_2_2a : ∀ (i : L0_4_5_2_2a.Input) (o : L0_4_5_2_2a.Output), L0_4_5_2_2a.Spec.pre i → OverrideControl_post_4_5_2_2a i o → L0_4_5_2_2a.Spec.post i o := by
  intros
  first
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7]; done)
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7]; omega)
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7]; decide)
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7]; grind)
  | (unfold OverrideControl_pre_4_5_2_2a OverrideControl_post_4_5_2_2a at *; simp_all; done)
  | (simp_all [OverrideControl_pre_4_5_2_2a, OverrideControl_post_4_5_2_2a, L0_4_5_2_2a.Spec, OverrideControl_pre_3_10_1_6, OverrideControl_post_3_10_1_6, OverrideControl_pre_4_1_3_2d, OverrideControl_post_4_1_3_2d, OverrideControl_pre_4_3_10_7, OverrideControl_post_4_3_10_7])

-- ===== component Speed =====

def Speed_pre_4_2_3_6b (i : L0_4_2_3_6b.Input) : Prop := 0 < i.ceilingSpeed
def Speed_post_4_2_3_6b (i : L0_4_2_3_6b.Input) (o : L0_4_2_3_6b.Output) : Prop := 
  (o.dmiDisplay = true ↔ i.supervisedSpeed = i.ceilingSpeed) ∧
  (o.dmiDisplay = false → i.supervisedSpeed ≠ i.ceilingSpeed)

def Speed_pre_4_3_2_7 (i : L0_4_3_2_7.Input) : Prop := i.brakeApplied = false
def Speed_post_4_3_2_7 (i : L0_4_3_2_7.Input) (o : L0_4_3_2_7.Output) : Prop := 
  (o.stopped = true ↔
    i.brakeApplied = true ∧ i.currentSpeed ≤ i.dangerPoint) ∧
  (o.stopped = false →
    o.stoppingPoint = i.dangerPoint + 1 - (i.currentSpeed - i.targetSpeed)) ∧
  (i.emergencyBrakeApplied = true →
    o.stopped = false)

def Speed_pre_4_3_3_2d (i : L0_4_3_3_2d.Input) : Prop := 0 < i.distanceToDangerPoint ∧ 0 < i.maxDecelerationRate ∧ 0 < i.initialSpeed
def Speed_post_4_3_3_2d (i : L0_4_3_3_2d.Input) (o : L0_4_3_3_2d.Output) : Prop := o.shallStopBeforeDanger ↔
  (o.releaseSpeed = 0 ∧ i.initialSpeed ≤ i.maxDecelerationRate * i.distanceToDangerPoint) ∨
  (o.releaseSpeed > 0 ∧
   (o.releaseSpeed ≤ i.initialSpeed ∧
    (o.releaseSpeed + (i.distanceToDangerPoint * i.maxDecelerationRate) / 2) ≤ i.initialSpeed))

def Speed_pre_4_3_3_3 (i : L0_4_3_3_3.Input) : Prop := i.timeSinceStationary ≥ i.releaseSpeedThreshold
def Speed_post_4_3_3_3 (i : L0_4_3_3_3.Input) (o : L0_4_3_3_3.Output) : Prop := 
  (o.releaseSpeed = 0 ↔ i.timeSinceStationary < i.releaseSpeedThreshold) ∧
  (o.releaseSpeed > 0 ↔ i.timeSinceStationary ≥ i.releaseSpeedThreshold ∧ i.distanceToDangerPoint > 0 ∧ i.isStationaryOrAfterThreshold)

def Speed_pre_4_5_2_5b (i : L0_4_5_2_5b.Input) : Prop := i.speed = 0
def Speed_post_4_5_2_5b (i : L0_4_5_2_5b.Input) (o : L0_4_5_2_5b.Output) : Prop := o.speedVisible = false

/-- Component Speed: owns 4.2.3.6b, 4.3.2.7, 4.3.3.2d, 4.3.3.3, 4.5.2.5b. -/
def SpeedContract : Contract TrainSysMsg TrainSysMsg where
  pre := fun m => match m with
    | .req_3_10_1_6 i => L0_3_10_1_6.Spec.pre i
    | .req_4_1_1_5 i => L0_4_1_1_5.Spec.pre i
    | .req_4_1_2_11 i => L0_4_1_2_11.Spec.pre i
    | .req_4_1_2_14b i => L0_4_1_2_14b.Spec.pre i
    | .req_4_1_3_2d i => L0_4_1_3_2d.Spec.pre i
    | .req_4_1_4_1 i => L0_4_1_4_1.Spec.pre i
    | .req_4_1_8_5 i => L0_4_1_8_5.Spec.pre i
    | .req_4_2_3_6b i => Speed_pre_4_2_3_6b i
    | .req_4_2_3_6c i => L0_4_2_3_6c.Spec.pre i
    | .req_4_3_10_7 i => L0_4_3_10_7.Spec.pre i
    | .req_4_3_2_7 i => Speed_pre_4_3_2_7 i
    | .req_4_3_3_2d i => Speed_pre_4_3_3_2d i
    | .req_4_3_3_3 i => Speed_pre_4_3_3_3 i
    | .req_4_3_4_2 i => L0_4_3_4_2.Spec.pre i
    | .req_4_4_7_1 i => L0_4_4_7_1.Spec.pre i
    | .req_4_5_2_2a i => L0_4_5_2_2a.Spec.pre i
    | .req_4_5_2_5b i => Speed_pre_4_5_2_5b i
    | .req_4_6_4_7 i => L0_4_6_4_7.Spec.pre i
    | .req_4_8_10_1 i => L0_4_8_10_1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_4_2_3_6b i => ∃ o, m' = .res_4_2_3_6b o ∧ Speed_post_4_2_3_6b i o
    | .req_4_3_2_7 i => ∃ o, m' = .res_4_3_2_7 o ∧ Speed_post_4_3_2_7 i o
    | .req_4_3_3_2d i => ∃ o, m' = .res_4_3_3_2d o ∧ Speed_post_4_3_3_2d i o
    | .req_4_3_3_3 i => ∃ o, m' = .res_4_3_3_3 o ∧ Speed_post_4_3_3_3 i o
    | .req_4_5_2_5b i => ∃ o, m' = .res_4_5_2_5b o ∧ Speed_post_4_5_2_5b i o
    | _ => m' = m

theorem trace_pre_Speed_4_2_3_6b : ∀ i : L0_4_2_3_6b.Input, L0_4_2_3_6b.Spec.pre i → Speed_pre_4_2_3_6b i := by
  intros
  first
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; done)
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; omega)
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; decide)
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; grind)
  | (unfold Speed_pre_4_2_3_6b Speed_post_4_2_3_6b at *; simp_all; done)
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b])

theorem trace_post_Speed_4_2_3_6b : ∀ (i : L0_4_2_3_6b.Input) (o : L0_4_2_3_6b.Output), L0_4_2_3_6b.Spec.pre i → Speed_post_4_2_3_6b i o → L0_4_2_3_6b.Spec.post i o := by
  intros
  first
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; done)
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; omega)
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; decide)
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; grind)
  | (unfold Speed_pre_4_2_3_6b Speed_post_4_2_3_6b at *; simp_all; done)
  | (simp_all [Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, L0_4_2_3_6b.Spec, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b])

theorem trace_pre_Speed_4_3_2_7 : ∀ i : L0_4_3_2_7.Input, L0_4_3_2_7.Spec.pre i → Speed_pre_4_3_2_7 i := by
  intros
  first
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; done)
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; omega)
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; decide)
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; grind)
  | (unfold Speed_pre_4_3_2_7 Speed_post_4_3_2_7 at *; simp_all; done)
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b])

theorem trace_post_Speed_4_3_2_7 : ∀ (i : L0_4_3_2_7.Input) (o : L0_4_3_2_7.Output), L0_4_3_2_7.Spec.pre i → Speed_post_4_3_2_7 i o → L0_4_3_2_7.Spec.post i o := by
  intros
  first
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; done)
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; omega)
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; decide)
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; grind)
  | (unfold Speed_pre_4_3_2_7 Speed_post_4_3_2_7 at *; simp_all; done)
  | (simp_all [Speed_pre_4_3_2_7, Speed_post_4_3_2_7, L0_4_3_2_7.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b])

theorem trace_pre_Speed_4_3_3_2d : ∀ i : L0_4_3_3_2d.Input, L0_4_3_3_2d.Spec.pre i → Speed_pre_4_3_3_2d i := by
  intros
  first
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; done)
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; omega)
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; decide)
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; grind)
  | (unfold Speed_pre_4_3_3_2d Speed_post_4_3_3_2d at *; simp_all; done)
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b])

theorem trace_post_Speed_4_3_3_2d : ∀ (i : L0_4_3_3_2d.Input) (o : L0_4_3_3_2d.Output), L0_4_3_3_2d.Spec.pre i → Speed_post_4_3_3_2d i o → L0_4_3_3_2d.Spec.post i o := by
  intros
  first
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; done)
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; omega)
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; decide)
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; grind)
  | (unfold Speed_pre_4_3_3_2d Speed_post_4_3_3_2d at *; simp_all; done)
  | (simp_all [Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, L0_4_3_3_2d.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_3, Speed_post_4_3_3_3, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b])

theorem trace_pre_Speed_4_3_3_3 : ∀ i : L0_4_3_3_3.Input, L0_4_3_3_3.Spec.pre i → Speed_pre_4_3_3_3 i := by
  intros
  first
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; done)
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; omega)
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; decide)
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; grind)
  | (unfold Speed_pre_4_3_3_3 Speed_post_4_3_3_3 at *; simp_all; done)
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b])

theorem trace_post_Speed_4_3_3_3 : ∀ (i : L0_4_3_3_3.Input) (o : L0_4_3_3_3.Output), L0_4_3_3_3.Spec.pre i → Speed_post_4_3_3_3 i o → L0_4_3_3_3.Spec.post i o := by
  intros
  first
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; done)
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; omega)
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; decide)
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b]; grind)
  | (unfold Speed_pre_4_3_3_3 Speed_post_4_3_3_3 at *; simp_all; done)
  | (simp_all [Speed_pre_4_3_3_3, Speed_post_4_3_3_3, L0_4_3_3_3.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b])

theorem trace_pre_Speed_4_5_2_5b : ∀ i : L0_4_5_2_5b.Input, L0_4_5_2_5b.Spec.pre i → Speed_pre_4_5_2_5b i := by
  intros
  first
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3]; done)
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3]; omega)
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3]; decide)
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3]; grind)
  | (unfold Speed_pre_4_5_2_5b Speed_post_4_5_2_5b at *; simp_all; done)
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3])

theorem trace_post_Speed_4_5_2_5b : ∀ (i : L0_4_5_2_5b.Input) (o : L0_4_5_2_5b.Output), L0_4_5_2_5b.Spec.pre i → Speed_post_4_5_2_5b i o → L0_4_5_2_5b.Spec.post i o := by
  intros
  first
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3]; done)
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3]; omega)
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3]; decide)
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3]; grind)
  | (unfold Speed_pre_4_5_2_5b Speed_post_4_5_2_5b at *; simp_all; done)
  | (simp_all [Speed_pre_4_5_2_5b, Speed_post_4_5_2_5b, L0_4_5_2_5b.Spec, Speed_pre_4_2_3_6b, Speed_post_4_2_3_6b, Speed_pre_4_3_2_7, Speed_post_4_3_2_7, Speed_pre_4_3_3_2d, Speed_post_4_3_3_2d, Speed_pre_4_3_3_3, Speed_post_4_3_3_3])

-- ===== component SpeedProfile =====

def SpeedProfile_pre_4_1_1_5 (i : L0_4_1_1_5.Input) : Prop := i.profiles.Nodup
def SpeedProfile_post_4_1_1_5 (i : L0_4_1_1_5.Input) (o : L0_4_1_1_5.Output) : Prop := 
  o.selected.category = (i.profiles.map (fun p => p.category)).headD "" ∧ o.selected.speeds = (i.profiles.map (fun p => p.speeds)).headD []

/-- Component SpeedProfile: owns 4.1.1.5. -/
def SpeedProfileContract : Contract TrainSysMsg TrainSysMsg where
  pre := fun m => match m with
    | .req_3_10_1_6 i => L0_3_10_1_6.Spec.pre i
    | .req_4_1_1_5 i => SpeedProfile_pre_4_1_1_5 i
    | .req_4_1_2_11 i => L0_4_1_2_11.Spec.pre i
    | .req_4_1_2_14b i => L0_4_1_2_14b.Spec.pre i
    | .req_4_1_3_2d i => L0_4_1_3_2d.Spec.pre i
    | .req_4_1_4_1 i => L0_4_1_4_1.Spec.pre i
    | .req_4_1_8_5 i => L0_4_1_8_5.Spec.pre i
    | .req_4_2_3_6b i => L0_4_2_3_6b.Spec.pre i
    | .req_4_2_3_6c i => L0_4_2_3_6c.Spec.pre i
    | .req_4_3_10_7 i => L0_4_3_10_7.Spec.pre i
    | .req_4_3_2_7 i => L0_4_3_2_7.Spec.pre i
    | .req_4_3_3_2d i => L0_4_3_3_2d.Spec.pre i
    | .req_4_3_3_3 i => L0_4_3_3_3.Spec.pre i
    | .req_4_3_4_2 i => L0_4_3_4_2.Spec.pre i
    | .req_4_4_7_1 i => L0_4_4_7_1.Spec.pre i
    | .req_4_5_2_2a i => L0_4_5_2_2a.Spec.pre i
    | .req_4_5_2_5b i => L0_4_5_2_5b.Spec.pre i
    | .req_4_6_4_7 i => L0_4_6_4_7.Spec.pre i
    | .req_4_8_10_1 i => L0_4_8_10_1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_4_1_1_5 i => ∃ o, m' = .res_4_1_1_5 o ∧ SpeedProfile_post_4_1_1_5 i o
    | _ => m' = m

theorem trace_pre_SpeedProfile_4_1_1_5 : ∀ i : L0_4_1_1_5.Input, L0_4_1_1_5.Spec.pre i → SpeedProfile_pre_4_1_1_5 i := by
  intros
  first
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec]; done)
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec]; omega)
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec]; decide)
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec]; grind)
  | (unfold SpeedProfile_pre_4_1_1_5 SpeedProfile_post_4_1_1_5 at *; simp_all; done)
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec])

theorem trace_post_SpeedProfile_4_1_1_5 : ∀ (i : L0_4_1_1_5.Input) (o : L0_4_1_1_5.Output), L0_4_1_1_5.Spec.pre i → SpeedProfile_post_4_1_1_5 i o → L0_4_1_1_5.Spec.post i o := by
  intros
  first
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec]; done)
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec]; omega)
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec]; decide)
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec]; grind)
  | (unfold SpeedProfile_pre_4_1_1_5 SpeedProfile_post_4_1_1_5 at *; simp_all; done)
  | (simp_all [SpeedProfile_pre_4_1_1_5, SpeedProfile_post_4_1_1_5, L0_4_1_1_5.Spec])

-- ===== component Train =====

def Train_pre_4_1_2_11 (i : L0_4_1_2_11.Input) : Prop := i.selectedTrain.isSome
def Train_post_4_1_2_11 (i : L0_4_1_2_11.Input) (o : L0_4_1_2_11.Output) : Prop := 
  o.confirmed = true ∧
  o.selectedTrain = i.selectedTrain ∧
  o.trains = i.trains ∧
  o.drivers = i.drivers

def Train_pre_4_1_2_14b (i : L0_4_1_2_14b.Input) : Prop := i.trainNumber ≠ 0 ∧ 0 < i.currentDriverId ∧ 0 < i.newDriverId
def Train_post_4_1_2_14b (i : L0_4_1_2_14b.Input) (o : L0_4_1_2_14b.Output) : Prop := 
  o.trainNumber = i.trainNumber ∧
  o.currentDriverId = i.newDriverId ∧
  o.newDriverId = i.newDriverId ∧
  (∃ d ∈ o.drivers, d.id = i.newDriverId) ∧
  (o.drivers.Nodup)

def Train_pre_4_1_4_1 (i : L0_4_1_4_1.Input) : Prop := i.driverSelection ∨ i.trackToTrain
def Train_post_4_1_4_1 (i : L0_4_1_4_1.Input) (o : L0_4_1_4_1.Output) : Prop := 
  (o.partialSupervision = true ↔ (i.driverSelection ∨ i.trackToTrain)) ∧
  (o.partialSupervision = i.driverSelection ∨ o.partialSupervision = i.trackToTrain)

def Train_pre_4_1_8_5 (i : L0_4_1_8_5.Input) : Prop := i.currentStatus ≠ "" ∧ i.newStatus ≠ ""
def Train_post_4_1_8_5 (i : L0_4_1_8_5.Input) (o : L0_4_1_8_5.Output) : Prop := 
  o.switched = true ↔
  (i.currentStatus = "Fitted" ∧ i.newStatus = "Unfitted") ∨
  (i.currentStatus = "Unfitted" ∧ i.newStatus = "Fitted")

def Train_pre_4_2_3_6c (i : L0_4_2_3_6c.Input) : Prop := True
def Train_post_4_2_3_6c (i : L0_4_2_3_6c.Input) (o : L0_4_2_3_6c.Output) : Prop := 
  o.targetDistance = i.targetDistance

def Train_pre_4_6_4_7 (i : L0_4_6_4_7.Input) : Prop := i.trains.Nodup
def Train_post_4_6_4_7 (i : L0_4_6_4_7.Input) (o : L0_4_6_4_7.Output) : Prop := 
  o.trains = i.trains ∧
  ∀ t ∈ o.trains, t.status = "emergency brake" ↔
  ∃ t' ∈ i.trains, t'.id = t.id ∧ t'.status = "emergency stop"

def Train_pre_4_8_10_1 (i : L0_4_8_10_1.Input) : Prop := i.brakeType ∈ ["Regenerative brake", "Eddy current brake", "Magnetic shoe brake"]
def Train_post_4_8_10_1 (i : L0_4_8_10_1.Input) (o : L0_4_8_10_1.Output) : Prop := o.brakeType = i.brakeType ∧ o.inhibited = i.inhibited

/-- Component Train: owns 4.1.2.11, 4.1.2.14b, 4.1.4.1, 4.1.8.5, 4.2.3.6c, 4.6.4.7, 4.8.10.1. -/
def TrainContract : Contract TrainSysMsg TrainSysMsg where
  pre := fun m => match m with
    | .req_3_10_1_6 i => L0_3_10_1_6.Spec.pre i
    | .req_4_1_1_5 i => L0_4_1_1_5.Spec.pre i
    | .req_4_1_2_11 i => Train_pre_4_1_2_11 i
    | .req_4_1_2_14b i => Train_pre_4_1_2_14b i
    | .req_4_1_3_2d i => L0_4_1_3_2d.Spec.pre i
    | .req_4_1_4_1 i => Train_pre_4_1_4_1 i
    | .req_4_1_8_5 i => Train_pre_4_1_8_5 i
    | .req_4_2_3_6b i => L0_4_2_3_6b.Spec.pre i
    | .req_4_2_3_6c i => Train_pre_4_2_3_6c i
    | .req_4_3_10_7 i => L0_4_3_10_7.Spec.pre i
    | .req_4_3_2_7 i => L0_4_3_2_7.Spec.pre i
    | .req_4_3_3_2d i => L0_4_3_3_2d.Spec.pre i
    | .req_4_3_3_3 i => L0_4_3_3_3.Spec.pre i
    | .req_4_3_4_2 i => L0_4_3_4_2.Spec.pre i
    | .req_4_4_7_1 i => L0_4_4_7_1.Spec.pre i
    | .req_4_5_2_2a i => L0_4_5_2_2a.Spec.pre i
    | .req_4_5_2_5b i => L0_4_5_2_5b.Spec.pre i
    | .req_4_6_4_7 i => Train_pre_4_6_4_7 i
    | .req_4_8_10_1 i => Train_pre_4_8_10_1 i
    | _ => True
  post := fun m m' => match m with
    | .req_4_1_2_11 i => ∃ o, m' = .res_4_1_2_11 o ∧ Train_post_4_1_2_11 i o
    | .req_4_1_2_14b i => ∃ o, m' = .res_4_1_2_14b o ∧ Train_post_4_1_2_14b i o
    | .req_4_1_4_1 i => ∃ o, m' = .res_4_1_4_1 o ∧ Train_post_4_1_4_1 i o
    | .req_4_1_8_5 i => ∃ o, m' = .res_4_1_8_5 o ∧ Train_post_4_1_8_5 i o
    | .req_4_2_3_6c i => ∃ o, m' = .res_4_2_3_6c o ∧ Train_post_4_2_3_6c i o
    | .req_4_6_4_7 i => ∃ o, m' = .res_4_6_4_7 o ∧ Train_post_4_6_4_7 i o
    | .req_4_8_10_1 i => ∃ o, m' = .res_4_8_10_1 o ∧ Train_post_4_8_10_1 i o
    | _ => m' = m

theorem trace_pre_Train_4_1_2_11 : ∀ i : L0_4_1_2_11.Input, L0_4_1_2_11.Spec.pre i → Train_pre_4_1_2_11 i := by
  intros
  first
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_1_2_11 Train_post_4_1_2_11 at *; simp_all; done)
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_post_Train_4_1_2_11 : ∀ (i : L0_4_1_2_11.Input) (o : L0_4_1_2_11.Output), L0_4_1_2_11.Spec.pre i → Train_post_4_1_2_11 i o → L0_4_1_2_11.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_1_2_11 Train_post_4_1_2_11 at *; simp_all; done)
  | (simp_all [Train_pre_4_1_2_11, Train_post_4_1_2_11, L0_4_1_2_11.Spec, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_pre_Train_4_1_2_14b : ∀ i : L0_4_1_2_14b.Input, L0_4_1_2_14b.Spec.pre i → Train_pre_4_1_2_14b i := by
  intros
  first
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_1_2_14b Train_post_4_1_2_14b at *; simp_all; done)
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_post_Train_4_1_2_14b : ∀ (i : L0_4_1_2_14b.Input) (o : L0_4_1_2_14b.Output), L0_4_1_2_14b.Spec.pre i → Train_post_4_1_2_14b i o → L0_4_1_2_14b.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_1_2_14b Train_post_4_1_2_14b at *; simp_all; done)
  | (simp_all [Train_pre_4_1_2_14b, Train_post_4_1_2_14b, L0_4_1_2_14b.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_pre_Train_4_1_4_1 : ∀ i : L0_4_1_4_1.Input, L0_4_1_4_1.Spec.pre i → Train_pre_4_1_4_1 i := by
  intros
  first
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_1_4_1 Train_post_4_1_4_1 at *; simp_all; done)
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_post_Train_4_1_4_1 : ∀ (i : L0_4_1_4_1.Input) (o : L0_4_1_4_1.Output), L0_4_1_4_1.Spec.pre i → Train_post_4_1_4_1 i o → L0_4_1_4_1.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_1_4_1 Train_post_4_1_4_1 at *; simp_all; done)
  | (simp_all [Train_pre_4_1_4_1, Train_post_4_1_4_1, L0_4_1_4_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_pre_Train_4_1_8_5 : ∀ i : L0_4_1_8_5.Input, L0_4_1_8_5.Spec.pre i → Train_pre_4_1_8_5 i := by
  intros
  first
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_1_8_5 Train_post_4_1_8_5 at *; simp_all; done)
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_post_Train_4_1_8_5 : ∀ (i : L0_4_1_8_5.Input) (o : L0_4_1_8_5.Output), L0_4_1_8_5.Spec.pre i → Train_post_4_1_8_5 i o → L0_4_1_8_5.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_1_8_5 Train_post_4_1_8_5 at *; simp_all; done)
  | (simp_all [Train_pre_4_1_8_5, Train_post_4_1_8_5, L0_4_1_8_5.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_pre_Train_4_2_3_6c : ∀ i : L0_4_2_3_6c.Input, L0_4_2_3_6c.Spec.pre i → Train_pre_4_2_3_6c i := by
  intros
  first
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_2_3_6c Train_post_4_2_3_6c at *; simp_all; done)
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_post_Train_4_2_3_6c : ∀ (i : L0_4_2_3_6c.Input) (o : L0_4_2_3_6c.Output), L0_4_2_3_6c.Spec.pre i → Train_post_4_2_3_6c i o → L0_4_2_3_6c.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_2_3_6c Train_post_4_2_3_6c at *; simp_all; done)
  | (simp_all [Train_pre_4_2_3_6c, Train_post_4_2_3_6c, L0_4_2_3_6c.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_6_4_7, Train_post_4_6_4_7, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_pre_Train_4_6_4_7 : ∀ i : L0_4_6_4_7.Input, L0_4_6_4_7.Spec.pre i → Train_pre_4_6_4_7 i := by
  intros
  first
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_6_4_7 Train_post_4_6_4_7 at *; simp_all; done)
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_post_Train_4_6_4_7 : ∀ (i : L0_4_6_4_7.Input) (o : L0_4_6_4_7.Output), L0_4_6_4_7.Spec.pre i → Train_post_4_6_4_7 i o → L0_4_6_4_7.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1]; done)
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1]; omega)
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1]; decide)
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1]; grind)
  | (unfold Train_pre_4_6_4_7 Train_post_4_6_4_7 at *; simp_all; done)
  | (simp_all [Train_pre_4_6_4_7, Train_post_4_6_4_7, L0_4_6_4_7.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_8_10_1, Train_post_4_8_10_1])

theorem trace_pre_Train_4_8_10_1 : ∀ i : L0_4_8_10_1.Input, L0_4_8_10_1.Spec.pre i → Train_pre_4_8_10_1 i := by
  intros
  first
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7]; done)
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7]; omega)
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7]; decide)
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7]; grind)
  | (unfold Train_pre_4_8_10_1 Train_post_4_8_10_1 at *; simp_all; done)
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7])

theorem trace_post_Train_4_8_10_1 : ∀ (i : L0_4_8_10_1.Input) (o : L0_4_8_10_1.Output), L0_4_8_10_1.Spec.pre i → Train_post_4_8_10_1 i o → L0_4_8_10_1.Spec.post i o := by
  intros
  first
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7]; done)
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7]; omega)
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7]; decide)
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7]; grind)
  | (unfold Train_pre_4_8_10_1 Train_post_4_8_10_1 at *; simp_all; done)
  | (simp_all [Train_pre_4_8_10_1, Train_post_4_8_10_1, L0_4_8_10_1.Spec, Train_pre_4_1_2_11, Train_post_4_1_2_11, Train_pre_4_1_2_14b, Train_post_4_1_2_14b, Train_pre_4_1_4_1, Train_post_4_1_4_1, Train_pre_4_1_8_5, Train_post_4_1_8_5, Train_pre_4_2_3_6c, Train_post_4_2_3_6c, Train_pre_4_6_4_7, Train_post_4_6_4_7])

theorem po1_Location_OverrideControl : Contract.Compatible LocationContract OverrideControlContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_10_1_6 i => cases hpost; exact trace_pre_OverrideControl_3_10_1_6 i hpre
  | res_3_10_1_6 o => cases hpost; exact trivial
  | req_4_1_1_5 i => cases hpost; exact hpre
  | res_4_1_1_5 o => cases hpost; exact trivial
  | req_4_1_2_11 i => cases hpost; exact hpre
  | res_4_1_2_11 o => cases hpost; exact trivial
  | req_4_1_2_14b i => cases hpost; exact hpre
  | res_4_1_2_14b o => cases hpost; exact trivial
  | req_4_1_3_2d i => cases hpost; exact trace_pre_OverrideControl_4_1_3_2d i hpre
  | res_4_1_3_2d o => cases hpost; exact trivial
  | req_4_1_4_1 i => cases hpost; exact hpre
  | res_4_1_4_1 o => cases hpost; exact trivial
  | req_4_1_8_5 i => cases hpost; exact hpre
  | res_4_1_8_5 o => cases hpost; exact trivial
  | req_4_2_3_6b i => cases hpost; exact hpre
  | res_4_2_3_6b o => cases hpost; exact trivial
  | req_4_2_3_6c i => cases hpost; exact hpre
  | res_4_2_3_6c o => cases hpost; exact trivial
  | req_4_3_10_7 i => cases hpost; exact trace_pre_OverrideControl_4_3_10_7 i hpre
  | res_4_3_10_7 o => cases hpost; exact trivial
  | req_4_3_2_7 i => cases hpost; exact hpre
  | res_4_3_2_7 o => cases hpost; exact trivial
  | req_4_3_3_2d i => cases hpost; exact hpre
  | res_4_3_3_2d o => cases hpost; exact trivial
  | req_4_3_3_3 i => cases hpost; exact hpre
  | res_4_3_3_3 o => cases hpost; exact trivial
  | req_4_3_4_2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_3_4_2 o => cases hpost; exact trivial
  | req_4_4_7_1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_4_7_1 o => cases hpost; exact trivial
  | req_4_5_2_2a i => cases hpost; exact trace_pre_OverrideControl_4_5_2_2a i hpre
  | res_4_5_2_2a o => cases hpost; exact trivial
  | req_4_5_2_5b i => cases hpost; exact hpre
  | res_4_5_2_5b o => cases hpost; exact trivial
  | req_4_6_4_7 i => cases hpost; exact hpre
  | res_4_6_4_7 o => cases hpost; exact trivial
  | req_4_8_10_1 i => cases hpost; exact hpre
  | res_4_8_10_1 o => cases hpost; exact trivial

theorem po1_OverrideControl_Speed : Contract.Compatible OverrideControlContract SpeedContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_10_1_6 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_10_1_6 o => cases hpost; exact trivial
  | req_4_1_1_5 i => cases hpost; exact hpre
  | res_4_1_1_5 o => cases hpost; exact trivial
  | req_4_1_2_11 i => cases hpost; exact hpre
  | res_4_1_2_11 o => cases hpost; exact trivial
  | req_4_1_2_14b i => cases hpost; exact hpre
  | res_4_1_2_14b o => cases hpost; exact trivial
  | req_4_1_3_2d i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_1_3_2d o => cases hpost; exact trivial
  | req_4_1_4_1 i => cases hpost; exact hpre
  | res_4_1_4_1 o => cases hpost; exact trivial
  | req_4_1_8_5 i => cases hpost; exact hpre
  | res_4_1_8_5 o => cases hpost; exact trivial
  | req_4_2_3_6b i => cases hpost; exact trace_pre_Speed_4_2_3_6b i hpre
  | res_4_2_3_6b o => cases hpost; exact trivial
  | req_4_2_3_6c i => cases hpost; exact hpre
  | res_4_2_3_6c o => cases hpost; exact trivial
  | req_4_3_10_7 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_3_10_7 o => cases hpost; exact trivial
  | req_4_3_2_7 i => cases hpost; exact trace_pre_Speed_4_3_2_7 i hpre
  | res_4_3_2_7 o => cases hpost; exact trivial
  | req_4_3_3_2d i => cases hpost; exact trace_pre_Speed_4_3_3_2d i hpre
  | res_4_3_3_2d o => cases hpost; exact trivial
  | req_4_3_3_3 i => cases hpost; exact trace_pre_Speed_4_3_3_3 i hpre
  | res_4_3_3_3 o => cases hpost; exact trivial
  | req_4_3_4_2 i => cases hpost; exact hpre
  | res_4_3_4_2 o => cases hpost; exact trivial
  | req_4_4_7_1 i => cases hpost; exact hpre
  | res_4_4_7_1 o => cases hpost; exact trivial
  | req_4_5_2_2a i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_5_2_2a o => cases hpost; exact trivial
  | req_4_5_2_5b i => cases hpost; exact trace_pre_Speed_4_5_2_5b i hpre
  | res_4_5_2_5b o => cases hpost; exact trivial
  | req_4_6_4_7 i => cases hpost; exact hpre
  | res_4_6_4_7 o => cases hpost; exact trivial
  | req_4_8_10_1 i => cases hpost; exact hpre
  | res_4_8_10_1 o => cases hpost; exact trivial

theorem po1_Speed_SpeedProfile : Contract.Compatible SpeedContract SpeedProfileContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_10_1_6 i => cases hpost; exact hpre
  | res_3_10_1_6 o => cases hpost; exact trivial
  | req_4_1_1_5 i => cases hpost; exact trace_pre_SpeedProfile_4_1_1_5 i hpre
  | res_4_1_1_5 o => cases hpost; exact trivial
  | req_4_1_2_11 i => cases hpost; exact hpre
  | res_4_1_2_11 o => cases hpost; exact trivial
  | req_4_1_2_14b i => cases hpost; exact hpre
  | res_4_1_2_14b o => cases hpost; exact trivial
  | req_4_1_3_2d i => cases hpost; exact hpre
  | res_4_1_3_2d o => cases hpost; exact trivial
  | req_4_1_4_1 i => cases hpost; exact hpre
  | res_4_1_4_1 o => cases hpost; exact trivial
  | req_4_1_8_5 i => cases hpost; exact hpre
  | res_4_1_8_5 o => cases hpost; exact trivial
  | req_4_2_3_6b i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_2_3_6b o => cases hpost; exact trivial
  | req_4_2_3_6c i => cases hpost; exact hpre
  | res_4_2_3_6c o => cases hpost; exact trivial
  | req_4_3_10_7 i => cases hpost; exact hpre
  | res_4_3_10_7 o => cases hpost; exact trivial
  | req_4_3_2_7 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_3_2_7 o => cases hpost; exact trivial
  | req_4_3_3_2d i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_3_3_2d o => cases hpost; exact trivial
  | req_4_3_3_3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_3_3_3 o => cases hpost; exact trivial
  | req_4_3_4_2 i => cases hpost; exact hpre
  | res_4_3_4_2 o => cases hpost; exact trivial
  | req_4_4_7_1 i => cases hpost; exact hpre
  | res_4_4_7_1 o => cases hpost; exact trivial
  | req_4_5_2_2a i => cases hpost; exact hpre
  | res_4_5_2_2a o => cases hpost; exact trivial
  | req_4_5_2_5b i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_5_2_5b o => cases hpost; exact trivial
  | req_4_6_4_7 i => cases hpost; exact hpre
  | res_4_6_4_7 o => cases hpost; exact trivial
  | req_4_8_10_1 i => cases hpost; exact hpre
  | res_4_8_10_1 o => cases hpost; exact trivial

theorem po1_SpeedProfile_Train : Contract.Compatible SpeedProfileContract TrainContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_10_1_6 i => cases hpost; exact hpre
  | res_3_10_1_6 o => cases hpost; exact trivial
  | req_4_1_1_5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_4_1_1_5 o => cases hpost; exact trivial
  | req_4_1_2_11 i => cases hpost; exact trace_pre_Train_4_1_2_11 i hpre
  | res_4_1_2_11 o => cases hpost; exact trivial
  | req_4_1_2_14b i => cases hpost; exact trace_pre_Train_4_1_2_14b i hpre
  | res_4_1_2_14b o => cases hpost; exact trivial
  | req_4_1_3_2d i => cases hpost; exact hpre
  | res_4_1_3_2d o => cases hpost; exact trivial
  | req_4_1_4_1 i => cases hpost; exact trace_pre_Train_4_1_4_1 i hpre
  | res_4_1_4_1 o => cases hpost; exact trivial
  | req_4_1_8_5 i => cases hpost; exact trace_pre_Train_4_1_8_5 i hpre
  | res_4_1_8_5 o => cases hpost; exact trivial
  | req_4_2_3_6b i => cases hpost; exact hpre
  | res_4_2_3_6b o => cases hpost; exact trivial
  | req_4_2_3_6c i => cases hpost; exact trace_pre_Train_4_2_3_6c i hpre
  | res_4_2_3_6c o => cases hpost; exact trivial
  | req_4_3_10_7 i => cases hpost; exact hpre
  | res_4_3_10_7 o => cases hpost; exact trivial
  | req_4_3_2_7 i => cases hpost; exact hpre
  | res_4_3_2_7 o => cases hpost; exact trivial
  | req_4_3_3_2d i => cases hpost; exact hpre
  | res_4_3_3_2d o => cases hpost; exact trivial
  | req_4_3_3_3 i => cases hpost; exact hpre
  | res_4_3_3_3 o => cases hpost; exact trivial
  | req_4_3_4_2 i => cases hpost; exact hpre
  | res_4_3_4_2 o => cases hpost; exact trivial
  | req_4_4_7_1 i => cases hpost; exact hpre
  | res_4_4_7_1 o => cases hpost; exact trivial
  | req_4_5_2_2a i => cases hpost; exact hpre
  | res_4_5_2_2a o => cases hpost; exact trivial
  | req_4_5_2_5b i => cases hpost; exact hpre
  | res_4_5_2_5b o => cases hpost; exact trivial
  | req_4_6_4_7 i => cases hpost; exact trace_pre_Train_4_6_4_7 i hpre
  | res_4_6_4_7 o => cases hpost; exact trivial
  | req_4_8_10_1 i => cases hpost; exact trace_pre_Train_4_8_10_1 i hpre
  | res_4_8_10_1 o => cases hpost; exact trivial

theorem po2_TrainSys : Contract.Refines (((((LocationContract).seq OverrideControlContract).seq SpeedContract).seq SpeedProfileContract).seq TrainContract) TrainSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_3_10_1_6 i => exact h
    | res_3_10_1_6 o => cases h
    | req_4_1_1_5 i => exact h
    | res_4_1_1_5 o => cases h
    | req_4_1_2_11 i => exact h
    | res_4_1_2_11 o => cases h
    | req_4_1_2_14b i => exact h
    | res_4_1_2_14b o => cases h
    | req_4_1_3_2d i => exact h
    | res_4_1_3_2d o => cases h
    | req_4_1_4_1 i => exact h
    | res_4_1_4_1 o => cases h
    | req_4_1_8_5 i => exact h
    | res_4_1_8_5 o => cases h
    | req_4_2_3_6b i => exact h
    | res_4_2_3_6b o => cases h
    | req_4_2_3_6c i => exact h
    | res_4_2_3_6c o => cases h
    | req_4_3_10_7 i => exact h
    | res_4_3_10_7 o => cases h
    | req_4_3_2_7 i => exact h
    | res_4_3_2_7 o => cases h
    | req_4_3_3_2d i => exact h
    | res_4_3_3_2d o => cases h
    | req_4_3_3_3 i => exact h
    | res_4_3_3_3 o => cases h
    | req_4_3_4_2 i => exact trace_pre_Location_4_3_4_2 i h
    | res_4_3_4_2 o => cases h
    | req_4_4_7_1 i => exact trace_pre_Location_4_4_7_1 i h
    | res_4_4_7_1 o => cases h
    | req_4_5_2_2a i => exact h
    | res_4_5_2_2a o => cases h
    | req_4_5_2_5b i => exact h
    | res_4_5_2_5b o => cases h
    | req_4_6_4_7 i => exact h
    | res_4_6_4_7 o => cases h
    | req_4_8_10_1 i => exact h
    | res_4_8_10_1 o => cases h
  · intro m z hpre h
    obtain ⟨y4, ⟨y3, ⟨y2, ⟨y1, h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
    cases m with
    | req_3_10_1_6 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_OverrideControl_3_10_1_6 i o hpre h2⟩
    | res_3_10_1_6 o => cases hpre
    | req_4_1_1_5 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_SpeedProfile_4_1_1_5 i o hpre h4⟩
    | res_4_1_1_5 o => cases hpre
    | req_4_1_2_11 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5
      exact Exists.intro _ ⟨rfl, trace_post_Train_4_1_2_11 i o hpre h5⟩
    | res_4_1_2_11 o => cases hpre
    | req_4_1_2_14b i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5
      exact Exists.intro _ ⟨rfl, trace_post_Train_4_1_2_14b i o hpre h5⟩
    | res_4_1_2_14b o => cases hpre
    | req_4_1_3_2d i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_OverrideControl_4_1_3_2d i o hpre h2⟩
    | res_4_1_3_2d o => cases hpre
    | req_4_1_4_1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5
      exact Exists.intro _ ⟨rfl, trace_post_Train_4_1_4_1 i o hpre h5⟩
    | res_4_1_4_1 o => cases hpre
    | req_4_1_8_5 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5
      exact Exists.intro _ ⟨rfl, trace_post_Train_4_1_8_5 i o hpre h5⟩
    | res_4_1_8_5 o => cases hpre
    | req_4_2_3_6b i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Speed_4_2_3_6b i o hpre h3⟩
    | res_4_2_3_6b o => cases hpre
    | req_4_2_3_6c i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5
      exact Exists.intro _ ⟨rfl, trace_post_Train_4_2_3_6c i o hpre h5⟩
    | res_4_2_3_6c o => cases hpre
    | req_4_3_10_7 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_OverrideControl_4_3_10_7 i o hpre h2⟩
    | res_4_3_10_7 o => cases hpre
    | req_4_3_2_7 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Speed_4_3_2_7 i o hpre h3⟩
    | res_4_3_2_7 o => cases hpre
    | req_4_3_3_2d i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Speed_4_3_3_2d i o hpre h3⟩
    | res_4_3_3_2d o => cases hpre
    | req_4_3_3_3 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Speed_4_3_3_3 i o hpre h3⟩
    | res_4_3_3_3 o => cases hpre
    | req_4_3_4_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Location_4_3_4_2 i o hpre h1⟩
    | res_4_3_4_2 o => cases hpre
    | req_4_4_7_1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Location_4_4_7_1 i o hpre h1⟩
    | res_4_4_7_1 o => cases hpre
    | req_4_5_2_2a i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_OverrideControl_4_5_2_2a i o hpre h2⟩
    | res_4_5_2_2a o => cases hpre
    | req_4_5_2_5b i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5
      exact Exists.intro _ ⟨rfl, trace_post_Speed_4_5_2_5b i o hpre h3⟩
    | res_4_5_2_5b o => cases hpre
    | req_4_6_4_7 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5
      exact Exists.intro _ ⟨rfl, trace_post_Train_4_6_4_7 i o hpre h5⟩
    | res_4_6_4_7 o => cases hpre
    | req_4_8_10_1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5
      exact Exists.intro _ ⟨rfl, trace_post_Train_4_8_10_1 i o hpre h5⟩
    | res_4_8_10_1 o => cases hpre

theorem system_sound_TrainSys {f1 : TrainSysMsg → TrainSysMsg} {f2 : TrainSysMsg → TrainSysMsg} {f3 : TrainSysMsg → TrainSysMsg} {f4 : TrainSysMsg → TrainSysMsg} {f5 : TrainSysMsg → TrainSysMsg}
    (h1 : LocationContract.Satisfies f1)
    (h2 : OverrideControlContract.Satisfies f2)
    (h3 : SpeedContract.Satisfies f3)
    (h4 : SpeedProfileContract.Satisfies f4)
    (h5 : TrainContract.Satisfies f5) :
    TrainSysSystemSpec.Satisfies (f5 ∘ (f4 ∘ (f3 ∘ (f2 ∘ f1)))) :=
  Contract.system_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_Location_OverrideControl po1_OverrideControl_Speed) po1_Speed_SpeedProfile) po1_SpeedProfile_Train) po2_TrainSys (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq po1_Location_OverrideControl po1_OverrideControl_Speed) po1_Speed_SpeedProfile) (Contract.seq_sound (Contract.compat_seq po1_Location_OverrideControl po1_OverrideControl_Speed) (Contract.seq_sound po1_Location_OverrideControl h1 h2) h3) h4) h5
