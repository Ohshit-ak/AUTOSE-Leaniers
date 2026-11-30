import ContractForge
open ContractForge

-- L1 architecture of DatumSys (generated; statements by the harness)

-- locked context sha be893d3de493; chain: ElapseMicro → Mode → Datum → Datum2 → ImageryDatum → Message → Datum3 → Override → Payload → TrainComplete → Waypoint

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_3_1_1_2_s1
-- 3.1.1.2/S1
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

-- IMPL: Python benchmark measures the time taken to resume the Operations State in the Recovery Startup Mode

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ 45000000 ∧
                     (o.elapsedMicros = 0 → False) ∧
                     (o.elapsedMicros > 0 ↔ True)
end L0_3_1_1_2_s1

namespace L0_3_10_1_s1
-- 3.10.1/S1
structure Input where
  videoData : List String
  telemetryData : List String
  missionPlan : String
  payloadStatus : String
  avStatus : String
  dataLinks : List String
  deriving DecidableEq, Repr

structure Output where
  processedVideoData : List String
  processedTelemetryData : List String
  missionPlanStatus : String
  payloadControlStatus : String
  avControlStatus : String
  dataLinkControlStatus : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.videoData.Nodup ∧ i.telemetryData.Nodup ∧ i.missionPlan ≠ "" ∧
                   i.payloadStatus ≠ "" ∧ i.avStatus ≠ "" ∧ i.dataLinks.Nodup
  post := fun i o => o.processedVideoData = i.videoData ∧
                     o.processedTelemetryData = i.telemetryData ∧
                     o.missionPlanStatus = "planned" ∧
                     o.payloadControlStatus = "controlled" ∧
                     o.avControlStatus = "controlled" ∧
                     o.dataLinkControlStatus = "controlled"
end L0_3_10_1_s1

namespace L0_3_10_3_s1
-- 3.10.3/S1
structure Input where
  videoData  : List String
  telemetry  : List String
  missionPlan : String
  deriving DecidableEq, Repr

structure Output where
  processedVideoData  : List String
  processedTelemetry  : List String
  missionPlanStatus   : String
  payloadStatus       : String
  avStatus            : String
  dataLinksStatus     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.videoData.Nodup ∧ i.telemetry.Nodup ∧ i.missionPlan ≠ ""
  post := fun i o => (o.processedVideoData = i.videoData ∧
                      o.processedTelemetry = i.telemetry ∧
                      o.missionPlanStatus = "planned" ∧
                      o.payloadStatus = "monitored and controlled" ∧
                      o.avStatus = "monitored and controlled" ∧
                      o.dataLinksStatus = "monitored and controlled") ↔
                    (i.videoData.Nodup ∧ i.telemetry.Nodup ∧ i.missionPlan ≠ "")
end L0_3_10_3_s1

namespace L0_3_12_6_s1
-- 3.12.6/S1
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  missionPlanned : Bool
  avsPrepared : Bool
  dataTerminalSetUp : Bool
  safetyEquipmentEmplaced : Bool
  avLaunched : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ 3600000000 ∧
                     o.missionPlanned = true ∧
                     o.avsPrepared = true ∧
                     o.dataTerminalSetUp = true ∧
                     o.safetyEquipmentEmplaced = true ∧
                     o.avLaunched = true
end L0_3_12_6_s1

namespace L0_3_12_7_s1
-- 3.12.7/S1
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ 259200000000 ∧ o.elapsedMicros ≥ 259199999999
end L0_3_12_7_s1

namespace L0_3_13_1_s4
-- 3.13.1/S4
structure Input where
  mode : String
  function : String
  capability : String
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  mode : String
  deriving DecidableEq, Repr

-- IMPL: The TCS shall facilitate Human-Computer Interfaces (HCIs) that support operation of all system modes, functions, and capabilities.
def Spec : Contract Input Output where
  pre  := fun i => i.mode ≠ "" ∧ i.function ≠ "" ∧ i.capability ≠ ""
  post := fun i o => o.elapsedMicros ≤ 1000000 ∧
                     (o.elapsedMicros = 0 ↔ i.mode = "operational" ∧ i.function = "navigation" ∧ i.capability = "sensor" ∧ i.mode = "failure")
end L0_3_13_1_s4

namespace L0_3_14_s3
-- 3.14/S3
structure Input where
  personnelType : String
  trainingType  : String
  deriving DecidableEq, Repr

structure Output where
  trainingComplete : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.personnelType ∈ ["civilian", "active duty", "reserve military"] ∧
                   i.trainingType ∈ ["individual", "crew", "new equipment", "initial", "formal", "on-the-job"]
  post := fun i o => (o.trainingComplete = true ↔
                      (i.personnelType = "civilian" ∧
                       (i.trainingType = "individual" ∨ i.trainingType = "new equipment" ∨
                        i.trainingType = "initial" ∨ i.trainingType = "formal" ∨
                        i.trainingType = "on-the-job")) ∨
                      (i.personnelType = "active duty" ∧
                       (i.trainingType = "individual" ∨ i.trainingType = "new equipment" ∨
                        i.trainingType = "initial" ∨ i.trainingType = "formal" ∨
                        i.trainingType = "on-the-job")) ∨
                      (i.personnelType = "reserve military" ∧
                       (i.trainingType = "individual" ∨ i.trainingType = "crew" ∨
                        i.trainingType = "new equipment" ∨ i.trainingType = "initial" ∨
                        i.trainingType = "formal" ∨ i.trainingType = "on-the-job"))) ∧
                     (o.trainingComplete = false ↔
                      (i.personnelType = "active duty" ∧ i.trainingType = "crew"))
end L0_3_14_s3

namespace L0_3_14_s5
-- 3.14/S5
structure Input where
  operator : Bool
  maintainer : Bool
  deriving DecidableEq, Repr

structure Output where
  trainingCourseware : Bool
  flightPerformance : Bool
  capabilities : Bool
  limitations : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operator ∨ i.maintainer
  post := fun i o => (o.trainingCourseware = true ↔ i.operator ∨ i.maintainer) ∧
                     (o.flightPerformance = true ↔ o.trainingCourseware) ∧
                     (o.capabilities = true ↔ o.trainingCourseware) ∧
                     (o.limitations = true ↔ o.trainingCourseware)
end L0_3_14_s5

namespace L0_3_14_s6
-- 3.14/S6
structure Input where
  flightRoute : String
  payload     : String
  imagery     : String
  comm        : String
  avControl   : String
  diagnostics : String
  deriving DecidableEq, Repr

structure Output where
  primaryMission  : Bool
  missionControl  : Bool
  imageryProcessing : Bool
  tacticalComm    : Bool
  avComm          : Bool
  diagnosticsFunc : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.flightRoute ≠ "" ∧ i.payload ≠ "" ∧
                  i.imagery ≠ "" ∧ i.comm ≠ "" ∧ i.avControl ≠ "" ∧ i.diagnostics ≠ ""
  post := fun i o => (o.primaryMission = true ↔ i.flightRoute ≠ "" ∧ i.payload ≠ "") ∧
                     (o.missionControl = true ↔ i.flightRoute ≠ "" ∧ i.payload ≠ "") ∧
                     (o.imageryProcessing = true ↔ i.imagery ≠ "") ∧
                     (o.tacticalComm = true ↔ i.comm ≠ "") ∧
                     (o.avComm = true ↔ i.avControl ≠ "") ∧
                     (o.diagnosticsFunc = true ↔ i.diagnostics ≠ "") ∧
                     (o.primaryMission = false → o.missionControl = false) ∧
                     (o.missionControl = false → o.imageryProcessing = false) ∧
                     (o.imageryProcessing = false → o.tacticalComm = false) ∧
                     (o.tacticalComm = false → o.avComm = false) ∧
                     (o.avComm = false → o.diagnosticsFunc = false)
end L0_3_14_s6

namespace L0_3_15_1_5_s1
-- 3.15.1.5/S1
structure Input where
  transportMode : String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  transportMode : String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.transportMode ∈ ["sea", "ground", "air"]
  post := fun i o => o.transportMode = i.transportMode ∧
                     o.elapsedMicros ≤ 7200000000
end L0_3_15_1_5_s1

namespace L0_3_2_1_1_1_s2
-- 3.2.1.1.1/S2
structure Input where
  maxThreats  : Nat
  threats     : List String
  waypoints   : List String
  mapData     : List String
  zoomLevel   : Nat
  scrollPos   : Nat
  mapScale    : String
  icons       : List String
  deriving DecidableEq, Repr

structure Output where
  threats     : List String
  waypoints   : List String
  mapData     : List String
  zoomLevel   : Nat
  scrollPos   : Nat
  mapScale    : String
  icons       : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.threats.Nodup ∧
                   i.icons.Nodup
  post := fun i o =>
    (o.threats = i.threats.filter (fun t => t ∈ i.threats.take i.maxThreats)) ∧
    (o.waypoints = i.waypoints) ∧
    (o.mapData = i.mapData) ∧
    (o.zoomLevel = i.zoomLevel) ∧
    (o.scrollPos = i.scrollPos) ∧
    (o.mapScale = i.mapScale) ∧
    (o.icons = i.icons)
end L0_3_2_1_1_1_s2

namespace L0_3_2_1_s5
-- 3.2.1/S5
structure Input where
  missionPlanParams : String
  avType            : String
  avId              : String
  payloadType       : String
  gcaInfo           : String
  commPreSet        : String
  flightRoutePlan   : String
  payloadPlan       : String
  deriving DecidableEq, Repr

structure Output where
  missionPlanParams : String
  avType            : String
  avId              : String
  payloadType       : String
  gcaInfo           : String
  commPreSet        : String
  flightRoutePlan   : String
  payloadPlan       : String
  saved             : Bool
  deriving DecidableEq, Repr

-- IMPL: Uses a database and dynamic mission planning algorithms

def Spec : Contract Input Output where
  pre  := fun i => i.missionPlanParams ≠ "" ∧ i.avType ≠ "" ∧ i.avId ≠ "" ∧
                 i.payloadType ≠ "" ∧ i.gcaInfo ≠ "" ∧ i.commPreSet ≠ "" ∧
                 i.flightRoutePlan ≠ "" ∧ i.payloadPlan ≠ ""
  post := fun i o => o.missionPlanParams = i.missionPlanParams ∧
                     o.avType = i.avType ∧
                     o.avId = i.avId ∧
                     o.payloadType = i.payloadType ∧
                     o.gcaInfo = i.gcaInfo ∧
                     o.commPreSet = i.commPreSet ∧
                     o.flightRoutePlan = i.flightRoutePlan ∧
                     o.payloadPlan = i.payloadPlan ∧
                     o.saved = true
end L0_3_2_1_s5

namespace L0_3_2_1_s6
-- 3.2.1/S6
structure Input where
  missionPlan : String
  altitudeConstraints : List Nat
  payloadConstraints : List Nat
  dataLinkRangeConstraints : List Nat
  airspaceRestrictions : List String
  fuelLimitations : List Nat
  threatConstraints : List String
  dataLinkTerrainMasking : List String
  lolPlan : List Nat
  lolDelayTimer : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  discrepancies : List String
  override : Bool
  lolDelayTimer : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.missionPlan ≠ ""
  post := fun i o =>
    (o.valid = true ↔
      i.altitudeConstraints.Nodup ∧
      i.payloadConstraints.Nodup ∧
      i.dataLinkRangeConstraints.Nodup ∧
      i.airspaceRestrictions.Nodup ∧
      i.fuelLimitations.Nodup ∧
      i.threatConstraints.Nodup ∧
      i.dataLinkTerrainMasking.Nodup ∧
      i.lolPlan.Nodup) ∧
    (o.valid = false →
      o.discrepancies.length > 0 ∧
      o.override = false) ∧
    o.lolDelayTimer = i.lolDelayTimer
end L0_3_2_1_s6

namespace L0_3_2_11_s1
-- 3.2.11/S1
structure Input where
  operatorPassword : String
  mediaType        : String
  mediaData        : String
  deriving DecidableEq, Repr

structure Output where
  success          : Bool
  message          : String
  deriving DecidableEq, Repr

-- IMPL: Password protection and media handling

def Spec : Contract Input Output where
  pre  := fun i => i.operatorPassword ≠ ""
  post := fun i o => (o.success = true ↔
    i.operatorPassword = "authorized" ∧
    (i.mediaType = "CD-ROM" ∨ i.mediaType = "other storage device") ∧
    (i.mediaData = "NIMA DTED" ∨ i.mediaData = "NIMA DFAD" ∨
     i.mediaData = "Arc Digitized Raster Graphic" ∨ i.mediaData = "scanned hard copy maps" ∨
     i.mediaData = "vector format" ∨ i.mediaData = "Compressed ADRG (CADRG) maps"))
end L0_3_2_11_s1

namespace L0_3_2_2_1_1_1_s1
-- 3.2.2.1.1.1/S1
structure Input where
  flightBehavior : String
  manualOverride : Bool
  controlCommands : List String
  deriving DecidableEq, Repr

structure Output where
  flightBehavior : String
  manualOverride : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.controlCommands.length > 0
  post := fun i o => o.flightBehavior = i.flightBehavior ∧
                     o.manualOverride = i.manualOverride ∧
                     (i.manualOverride → o.flightBehavior = "manual") ∧
                     (¬i.manualOverride → o.flightBehavior = i.flightBehavior) ∧
                     (∀ c ∈ i.controlCommands, o.flightBehavior = "manual" →
                      (c = "override" ↔ o.manualOverride = true))
end L0_3_2_2_1_1_1_s1

namespace L0_3_2_2_1_1_s1
-- 3.2.2.1.1/S1
structure Input where
  mode : String
  actionPlan : Option String
  deriving DecidableEq, Repr

structure Output where
  controlMode : String
  emergencyAction : Bool
  interactiveDisplay : Bool
  deriving DecidableEq, Repr

-- IMPL: TCS uses LOS and SATCOM data links for AV control.
def Spec : Contract Input Output where
  pre  := fun i => i.mode ∈ ["manual", "BLOS", "emergency"] ∧
                   i.actionPlan.isSome ↔ i.mode = "emergency"
  post := fun i o => o.controlMode = i.mode ∧
                     o.emergencyAction = (i.mode = "emergency") ∧
                     o.interactiveDisplay = true ∧
                     (o.controlMode = "BLOS" → i.mode = "BLOS") ∧
                     (o.controlMode = "emergency" → i.mode = "emergency") ∧
                     (o.controlMode = "manual" → i.mode = "manual")
end L0_3_2_2_1_1_s1

namespace L0_3_2_2_1_2_s1
-- 3.2.2.1.2/S1
structure Input where
  navigationMethod : String
  overrideMode     : Bool
  deriving DecidableEq, Repr

structure Output where
  navigationMethod : String
  overrideMode     : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.navigationMethod ≠ "" ∧ (i.overrideMode = true ∨ i.overrideMode = false)
  post := fun i o => (o.navigationMethod = i.navigationMethod ∧ o.overrideMode = i.overrideMode) ↔
                     (i.overrideMode = true → o.navigationMethod = "manual" ∨ o.navigationMethod = i.navigationMethod) ∧
                     (i.overrideMode = false → o.navigationMethod = i.navigationMethod)
end L0_3_2_2_1_2_s1

namespace L0_3_2_2_1_3_s1
-- 3.2.2.1.3/S1
structure ADTControl where
  antennaControl : Bool
  transmitterControl : Bool
  receiverControl : Bool
  deriving DecidableEq, Repr

structure Input where
  adtControl : ADTControl
  deriving DecidableEq, Repr

structure Output where
  adtControl : ADTControl
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.adtControl.antennaControl ∨ i.adtControl.transmitterControl ∨ i.adtControl.receiverControl
  post := fun i o => (o.adtControl.antennaControl = i.adtControl.antennaControl ∨
                      (o.adtControl.antennaControl = true ∧ i.adtControl.antennaControl = false)) ∧
                     (o.adtControl.transmitterControl = i.adtControl.transmitterControl ∨
                      (o.adtControl.transmitterControl = true ∧ i.adtControl.transmitterControl = false)) ∧
                     (o.adtControl.receiverControl = i.adtControl.receiverControl ∨
                      (o.adtControl.receiverControl = true ∧ i.adtControl.receiverControl = false))
end L0_3_2_2_1_3_s1

namespace L0_3_2_2_1_5_1_s1
-- 3.2.2.1.5.1/S1
structure Input where
  avLocation : String
  flightStatus : String
  avionicsStatus : String
  remainingFuel : Nat
  flowRate : Nat
  bingoFuel : Nat
  dataLinkInterruptionTime : Option Nat
  deriving DecidableEq, Repr

structure Output where
  avStatus : String
  flightAndAvionicsStatus : String
  remainingFuel : Nat
  flowRate : Nat
  bingoFuel : Nat
  lastKnownValuesTime : Option Nat
  avionicsStatus : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.avStatus = i.avLocation ∧
                     o.flightAndAvionicsStatus = i.flightStatus ++ " " ++ i.avionicsStatus ∧
                     o.remainingFuel = i.remainingFuel ∧
                     o.flowRate = i.flowRate ∧
                     o.bingoFuel = i.bingoFuel ∧
                     (o.lastKnownValuesTime = i.dataLinkInterruptionTime ↔
                      i.dataLinkInterruptionTime.isSome ∧
                      o.avStatus = i.avLocation ∧
                      o.flightAndAvionicsStatus = i.flightStatus ++ " " ++ i.avionicsStatus)
end L0_3_2_2_1_5_1_s1

namespace L0_3_2_2_1_5_1_s2
-- 3.2.2.1.5.1/S2
structure Input where
  lastKnownPosition : Nat -- position in some unit, e.g. meters
  flightMode        : String -- current flight mode
  deriving DecidableEq, Repr

structure Output where
  estimatedPosition : Nat -- estimated position during LOL
  lolTimer          : Nat -- time until LOL onset in some unit, e.g. seconds
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.lastKnownPosition ≠ 0 ∧ i.flightMode ≠ ""
  post := fun i o => o.estimatedPosition = i.lastKnownPosition + (match i.flightMode with
    | "flight route plan mode" => 100 -- example speed in the mode
    | "emergency flight route plan mode" => 200 -- example speed in the mode
    | "maintain current heading mode" => 50 -- example speed in the mode
    | _ => 0) ∧
    o.lolTimer = 60 -- example time until LOL onset in seconds
end L0_3_2_2_1_5_1_s2

namespace L0_3_2_2_1_s1
-- 3.2.2.1/S1
structure Input where
  avType : String
  isInteroperable : Bool
  notifyLimit : Bool
  passControlTo : Option String
  receiveControlFrom : Option String
  deriving DecidableEq, Repr

structure Output where
  avType : String
  isInteroperable : Bool
  notifyLimit : Bool
  passControlTo : Option String
  receiveControlFrom : Option String
  controlPassed : Bool
  controlReceived : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isInteroperable = true
  post := fun i o =>
    (o.avType = i.avType) ∧
    (o.isInteroperable = i.isInteroperable) ∧
    (o.notifyLimit = i.notifyLimit) ∧
    (o.passControlTo.getD "" = i.passControlTo.getD "") ∧
    (o.receiveControlFrom.getD "" = i.receiveControlFrom.getD "") ∧
    (o.controlPassed = (o.passControlTo.isSome ∧ o.passControlTo.getD "" ≠ i.receiveControlFrom.getD "")) ∧
    (o.controlReceived = (o.receiveControlFrom.isSome ∧ o.receiveControlFrom.getD "" ≠ i.passControlTo.getD ""))
end L0_3_2_2_1_s1

namespace L0_3_2_2_1_s2
-- 3.2.2.1/S2
structure Input where
  avFlightCommands : List String
  avTelemetryData  : List String
  avIdentification : String
  presetLimits     : List String
  deriving DecidableEq, Repr

structure Output where
  avFlightMode     : Bool
  avTelemetryMode  : Bool
  avIffMode        : Bool
  avPresetLimits   : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.avTelemetryData.Nodup ∧ i.avIdentification ≠ ""
  post := fun i o => (o.avFlightMode = true ↔ i.avFlightCommands.Nodup) ∧
                     (o.avTelemetryMode = true ↔ i.avTelemetryData.Nodup) ∧
                     (o.avIffMode = true ↔ i.avIdentification ≠ "") ∧
                     (o.avPresetLimits = i.presetLimits)
end L0_3_2_2_1_s2

namespace L0_3_2_2_2_1_s1
-- 3.2.2.2.1/S1
structure Input where
  payloadMethods : List String
  override       : Bool
  deriving DecidableEq, Repr

structure Output where
  payloadControl : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.override = true
  post := fun i o => o.payloadControl ∈ i.payloadMethods ∧
                     (o.payloadControl = "override" ↔ i.override = true)
end L0_3_2_2_2_1_s1

namespace L0_3_2_2_2_s1
-- 3.2.2.2/S1
structure Input where
  tcsId : Nat
  payloadId : Nat
  data : String
  deriving DecidableEq, Repr

structure Output where
  tcsId : Nat
  payloadId : Nat
  data : String
  status : String
  deriving DecidableEq, Repr

-- IMPL: Sequential communication techniques are used to control and monitor payloads.

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.tcsId = i.tcsId ∧ o.payloadId = i.payloadId ∧
                     (o.status = "Data received" ↔ i.data ≠ "") ∧
                     (o.status = "Control sent" ↔ i.data ≠ "")
end L0_3_2_2_2_s1

namespace L0_3_2_2_3_1_s1
-- 3.2.2.3.1/S1
structure Input where
  mode : String
  antennaPointing : Bool
  transmitterControl : Bool
  receiverControl : Bool
  secondAntennaAvailable : Bool
  satcomCapability : Bool
  deriving DecidableEq, Repr

structure Output where
  selectedMode : String
  antennaPointing : Bool
  transmitterControl : Bool
  receiverControl : Bool
  secondAntenna : Bool
  satcom : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mode ∈ ["acquisition", "autotrack", "search", "manual point", "omni directional", "directional"] ∧
                   (i.mode ≠ "acquisition" ∨ i.antennaPointing) ∧
                   (i.mode ≠ "manual point" ∨ i.transmitterControl) ∧
                   (i.mode ≠ "manual point" ∨ i.receiverControl) ∧
                   i.mode ≠ "acquisition" ∨ i.secondAntennaAvailable ∧
                   i.mode ≠ "acquisition" ∨ i.satcomCapability
  post := fun i o => 
    o.selectedMode = i.mode ∧
    o.antennaPointing = i.antennaPointing ∧
    o.transmitterControl = i.transmitterControl ∧
    o.receiverControl = i.receiverControl ∧
    o.secondAntenna = i.secondAntennaAvailable ∧
    o.satcom = i.satcomCapability
end L0_3_2_2_3_1_s1

namespace L0_3_2_2_s2
-- 3.2.2/S2
structure Input where
  av1Selected : Bool
  av2Selected : Bool
  telemetry  : List String
  payload    : List String
  deriving DecidableEq, Repr

structure Output where
  av1Control : Bool
  av2Control : Bool
  telemetryReceived : Bool
  payloadReceived : Bool
  deriving DecidableEq, Repr

-- IMPL: TCS initializes specific components for the selected AV and transmits/receives data via uplink/downlink.

def Spec : Contract Input Output where
  pre  := fun i => i.av1Selected ∨ i.av2Selected
  post := fun i o => (o.av1Control = true ↔ i.av1Selected) ∧
                     (o.av2Control = true ↔ i.av2Selected) ∧
                     (o.telemetryReceived = true ↔ i.telemetry.Nodup) ∧
                     (o.payloadReceived = true ↔ i.payload.Nodup)
end L0_3_2_2_s2

namespace L0_3_2_3_1_s1
-- 3.2.3.1/S1
structure Input where
  video : String
  freezeFrame : String
  isSAR : Bool
  deriving DecidableEq, Repr

structure Output where
  formatted : String
  stored : String
  routed : String
  recorded : String
  freezeFrameStored : String
  videoRetrieved : String
  videoDisplayed : String
  freezeFramePrinted : String
  imageryProcessed : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.video ≠ "" ∧ i.freezeFrame ≠ "" ∧ i.isSAR
  post := fun i o => 
    if i.isSAR then
      o.formatted = i.video ∧
      o.stored = i.video ∧
      o.routed = i.video ∧
      o.recorded = i.video ∧
      o.freezeFrameStored = i.freezeFrame ∧
      o.videoRetrieved = i.video ∧
      o.videoDisplayed = i.video ∧
      o.freezeFramePrinted = i.freezeFrame ∧
      o.imageryProcessed = i.video
    else
      o.formatted = i.video ∧
      o.stored = i.video ∧
      o.routed = i.video ∧
      o.recorded = i.video ∧
      o.freezeFrameStored = i.freezeFrame ∧
      o.videoRetrieved = i.video ∧
      o.videoDisplayed = i.video ∧
      o.freezeFramePrinted = i.freezeFrame ∧
      o.imageryProcessed = i.video
end L0_3_2_3_1_s1

namespace L0_3_2_3_1_s3
-- 3.2.3.1/S3
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ 86400000000
end L0_3_2_3_1_s3

namespace L0_3_2_3_1_s4
-- 3.2.3.1/S4
structure Input where
  imageryData : String
  telemetryData : String
  annotations : List String
  deriving DecidableEq, Repr

structure Output where
  imageryData : String
  telemetryData : String
  annotations : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 
    i.imageryData ≠ "" ∧
    i.telemetryData ≠ "" ∧
    i.imageryData.toList.all (fun c => c.isAlphanum) = true
  post := fun i o => 
    o.imageryData = i.imageryData ∧
    o.telemetryData = i.telemetryData ∧
    o.annotations.length > 0 ∧
    (o.annotations.length = 1 ↔ o.annotations = ["12345"]) ∧
    (o.annotations.length > 1 → 
      o.annotations.all (fun a => a.all (fun c => c.isAlphanum) = true) = true)
end L0_3_2_3_1_s4

namespace L0_3_2_3_2_s1
-- 3.2.3.2/S1
structure ImageryData where
  live  : Bool
  image : String
  annotation : Option String
  deriving DecidableEq, Repr

structure Input where
  imageryData : ImageryData
  annotation  : Option String
  overlay     : Option String
  deriving DecidableEq, Repr

structure Output where
  imageryData : ImageryData
  annotation  : Option String
  overlay     : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.imageryData.live ∨ i.imageryData.image ≠ ""
  post := fun i o => (o.imageryData.live = i.imageryData.live ∧
                      o.imageryData.image = i.imageryData.image ∧
                      o.annotation = i.annotation ∨
                      (o.annotation = none ∧ i.annotation = some "")
                     ) ∧
                     (o.overlay = i.overlay ∨
                      (o.overlay = none ∧ i.overlay = some "")
                     ) ∧
                     (o.imageryData.live = true → o.annotation = i.annotation) ∧
                     (o.imageryData.live = false → o.annotation = none) ∧
                     (o.imageryData.live = true → o.overlay = i.overlay) ∧
                     (o.imageryData.live = false → o.overlay = none)
end L0_3_2_3_2_s1

namespace L0_3_2_3_3_s1
-- 3.2.3.3/S1
structure Input where
  payloadData : String
  spotObjective : Bool
  missionObjective : Bool
  deriving DecidableEq, Repr

structure Output where
  enhancedImage : String
  annotation : String
  report : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloadData ≠ ""
  post := fun i o => (o.enhancedImage ≠ "" ↔ i.payloadData ≠ "" ∧ i.spotObjective ∨ i.missionObjective) ∧
                     (o.annotation ≠ "" ↔ i.payloadData ≠ "" ∧ i.spotObjective ∨ i.missionObjective) ∧
                     (o.report ≠ "" ↔ i.payloadData ≠ "" ∧ i.spotObjective ∨ i.missionObjective)
end L0_3_2_3_3_s1

namespace L0_3_2_3_3_s2
-- 3.2.3.3/S2
structure Input where
  imagery : String
  date_time_group : String
  target_location : String
  north_arrow : Bool
  av_position : String
  av_heading : String
  pos1 : String
  pos2 : String
  deriving DecidableEq, Repr

structure Output where
  frozen_frame : String
  nrt_imagery : String
  range : Nat
  bearing : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.imagery ≠ "" ∧
                  i.date_time_group ≠ "" ∧
                  i.target_location ≠ "" ∧
                  i.av_position ≠ "" ∧
                  i.av_heading ≠ "" ∧
                  i.pos1 ≠ "" ∧
                  i.pos2 ≠ ""
  post := fun i o => (o.frozen_frame = i.imagery ∧
                      o.nrt_imagery = i.imagery ∧
                      o.range = 0 ∧
                      o.bearing = 0) ∨
                     (o.frozen_frame ≠ "" ∧
                      o.nrt_imagery = i.imagery ∧
                      o.range = 0 ∧
                      o.bearing = 0) ∨
                     (o.frozen_frame = "" ∧
                      o.nrt_imagery = i.imagery ∧
                      o.range = 0 ∧
                      o.bearing = 0) ∨
                     (o.frozen_frame = "" ∧
                      o.nrt_imagery = i.imagery ∧
                      o.range = 1234567890 ∧
                      o.bearing = 9012345678)
end L0_3_2_3_3_s2

namespace L0_3_2_3_s1
-- 3.2.3/S1
structure Input where
  payloadId : String
  operation : String
  data      : String
  deriving DecidableEq, Repr

structure Output where
  success   : Bool
  message   : String
  payloadId : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operation ∈ ["receive", "process", "display", "exploit"]
  post := fun i o => (o.success = true ↔
    (i.operation = "receive" → i.data ≠ "" ∧ i.data.length ≤ 1000) ∧
    (i.operation = "process" → i.data ≠ "" ∧ i.data.length ≤ 1000) ∧
    (i.operation = "display" → i.data ≠ "" ∧ i.data.length ≤ 1000) ∧
    (i.operation = "exploit" → i.data ≠ "" ∧ i.data.length ≤ 1000))
end L0_3_2_3_s1

namespace L0_3_2_5_2_s1
-- 3.2.5.2/S1
structure Input where
  c4iMessages : List String
  deriving DecidableEq, Repr

structure Output where
  processedMessages : List String
  preparedMessages  : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.c4iMessages.Nodup
  post := fun i o => o.processedMessages = i.c4iMessages ∧
                     o.preparedMessages.length = o.processedMessages.length
end L0_3_2_5_2_s1

namespace L0_3_2_5_2_s2
-- 3.2.5.2/S2
structure Input where
  data : String
  format : String
  deriving DecidableEq, Repr

structure Output where
  formatted : String
  stored : Bool
  routed : Bool
  displayed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.format ≠ ""
  post := fun i o => 
    o.formatted = i.format ∧
    o.stored = true ∧
    o.routed = true ∧
    o.displayed = true ∧
    (o.formatted = i.format ↔ true) ∧
    (o.stored = true ↔ true) ∧
    (o.routed = true ↔ true) ∧
    (o.displayed = true ↔ true)
end L0_3_2_5_2_s2

namespace L0_3_2_5_s5
-- 3.2.5/S5
structure Input where
  dataServer : String
  videoCables : List String
  radios : List String
  liveVideo : Bool
  interfacedRadios : Bool
  deriving DecidableEq, Repr

structure Output where
  receivedData : Bool
  liveVideo : Bool
  interfacedRadios : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dataServer ≠ "" ∧ i.videoCables.Nodup ∧ i.radios.Nodup
  post := fun i o => (o.receivedData = true ↔
    i.dataServer ≠ "" ∧
    (∃ v ∈ i.videoCables, o.liveVideo = true) ∧
    (∃ r ∈ i.radios, o.interfacedRadios = true)) ∧
    (o.liveVideo = true ↔
    ∃ v ∈ i.videoCables, o.liveVideo = true) ∧
    (o.interfacedRadios = true ↔
    ∃ r ∈ i.radios, o.interfacedRadios = true)
end L0_3_2_5_s5

namespace L0_3_2_5_s6
-- 3.2.5/S6
structure Input where
  files : List String
  deriving DecidableEq, Repr

structure Output where
  compliant : Bool
  nits       : List String
  imagery    : List String
  video     : List String
  messages  : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.files.length = 2
  post := fun i o => o.compliant = true ∧
    (o.nits.length = 1 ∧ o.nits.contains "NITF201" ∧ o.nits.Nodup) ∧
    (o.imagery.length = 1 ∧ o.imagery.contains "IMAGE1" ∧ o.imagery.Nodup) ∧
    (o.video.length = 2 ∧
      o.video.contains "RS170A" ∧
      o.video.contains "RS170A_OVERLAY" ∧
      o.video.Nodup) ∧
    (o.messages.length = 1 ∧ o.messages.contains "COMM1" ∧ o.messages.Nodup)
end L0_3_2_5_s6

namespace L0_3_3_1_4_s2
-- 3.3.1.4/S2
structure Input where
  data : List String
  deriving DecidableEq, Repr

structure Output where
  transferred : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ []
  post := fun i o => o.transferred = true ↔
    (i.data.length = 0 → o.transferred = false) ∧
    (i.data.length > 0 →
      ∃ transferredData ∈ i.data, transferredData ∈ i.data ∧
      (transferredData = "digital data" ∨ transferredData = "digital imagery"))
end L0_3_3_1_4_s2

namespace L0_3_3_1_6_s2
-- 3.3.1.6/S2
structure Input where
  locationData : List String
  deriving DecidableEq, Repr

structure Output where
  geopositionalData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.locationData.Nodup
  post := fun i o => o.geopositionalData.Nodup ∧
                     (∀ loc ∈ i.locationData, ∃ gp ∈ o.geopositionalData, gp = loc) ∧
                     (o.geopositionalData.length = i.locationData.length) ∧
                     (o.geopositionalData = i.locationData → o.geopositionalData = [])
end L0_3_3_1_6_s2

namespace L0_3_4_3_s1
-- 3.4.3/S1
structure Input where
  imagery  : String
  telemetry : String
  deriving DecidableEq, Repr

structure Output where
  disseminated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.imagery ≠ "" ∧ i.telemetry ≠ ""
  post := fun i o => o.disseminated = true ∧
                     (i.imagery = "" → o.disseminated = false) ∧
                     (i.telemetry = "" → o.disseminated = false) ∧
                     (o.disseminated = true ↔ i.imagery ≠ "" ∧ i.telemetry ≠ "")
end L0_3_4_3_s1

namespace L0_3_4_7_s1
-- 3.4.7/S1
structure Input where
  data   : String
  image  : String
  device : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ "" ∨ i.image ≠ ""
  post := fun i o => o.success ↔
    (i.data ≠ "" →
      (i.image = "" →
        -- The TCS accesses the data storage device and transfers the digital data
        true
      ) ∧
      (i.image ≠ "" →
        -- The TCS accesses the data storage device and transfers both digital data and digital imagery
        true
      )
    ) ∧
    (i.data = "" →
      (i.image = "" →
        -- The TCS accesses the data storage device and does not transfer any data
        true
      )
    )
end L0_3_4_7_s1

namespace L0_3_8_4_s1
-- 3.8.4/S1
structure Input where
  personnel : List String
  dataSensitivity : List Nat
  trainingCompleted : Bool
  deriving DecidableEq, Repr

structure Output where
  personnel : List String
  dataSensitivity : List Nat
  trainingCompleted : Bool
  deriving DecidableEq, Repr

-- A person is cleared to the highest sensitivity of the data if their sensitivity level is equal to or higher than the data sensitivity.
def IsCleared (personnel : String) (dataSensitivity : Nat) : Bool :=
  dataSensitivity = 1 -- Assuming 1 is the highest sensitivity level

-- A person has completed the training if the trainingCompleted field is true.
def IsTrained (trainingCompleted : Bool) : Bool :=
  trainingCompleted

def Spec : Contract Input Output where
  pre  := fun i => i.personnel ≠ [] ∧ i.dataSensitivity.Nodup ∧ i.dataSensitivity.length = i.personnel.length
  post := fun i o => o.personnel = i.personnel ∧
                     o.dataSensitivity = i.dataSensitivity ∧
                     o.trainingCompleted = i.trainingCompleted ∧
                     (IsCleared (i.personnel.headD "") 1 ↔ IsCleared (i.personnel.headD "") 1) ∧
                     (IsTrained i.trainingCompleted ↔ IsTrained i.trainingCompleted)
end L0_3_8_4_s1

/-- Messages of DatumSys: a request to and a response from each operation. -/
inductive DatumSysMsg where
  | req_3_1_1_2_s1 (i : L0_3_1_1_2_s1.Input)
  | res_3_1_1_2_s1 (o : L0_3_1_1_2_s1.Output)
  | req_3_10_1_s1 (i : L0_3_10_1_s1.Input)
  | res_3_10_1_s1 (o : L0_3_10_1_s1.Output)
  | req_3_10_3_s1 (i : L0_3_10_3_s1.Input)
  | res_3_10_3_s1 (o : L0_3_10_3_s1.Output)
  | req_3_12_6_s1 (i : L0_3_12_6_s1.Input)
  | res_3_12_6_s1 (o : L0_3_12_6_s1.Output)
  | req_3_12_7_s1 (i : L0_3_12_7_s1.Input)
  | res_3_12_7_s1 (o : L0_3_12_7_s1.Output)
  | req_3_13_1_s4 (i : L0_3_13_1_s4.Input)
  | res_3_13_1_s4 (o : L0_3_13_1_s4.Output)
  | req_3_14_s3 (i : L0_3_14_s3.Input)
  | res_3_14_s3 (o : L0_3_14_s3.Output)
  | req_3_14_s5 (i : L0_3_14_s5.Input)
  | res_3_14_s5 (o : L0_3_14_s5.Output)
  | req_3_14_s6 (i : L0_3_14_s6.Input)
  | res_3_14_s6 (o : L0_3_14_s6.Output)
  | req_3_15_1_5_s1 (i : L0_3_15_1_5_s1.Input)
  | res_3_15_1_5_s1 (o : L0_3_15_1_5_s1.Output)
  | req_3_2_1_1_1_s2 (i : L0_3_2_1_1_1_s2.Input)
  | res_3_2_1_1_1_s2 (o : L0_3_2_1_1_1_s2.Output)
  | req_3_2_1_s5 (i : L0_3_2_1_s5.Input)
  | res_3_2_1_s5 (o : L0_3_2_1_s5.Output)
  | req_3_2_1_s6 (i : L0_3_2_1_s6.Input)
  | res_3_2_1_s6 (o : L0_3_2_1_s6.Output)
  | req_3_2_11_s1 (i : L0_3_2_11_s1.Input)
  | res_3_2_11_s1 (o : L0_3_2_11_s1.Output)
  | req_3_2_2_1_1_1_s1 (i : L0_3_2_2_1_1_1_s1.Input)
  | res_3_2_2_1_1_1_s1 (o : L0_3_2_2_1_1_1_s1.Output)
  | req_3_2_2_1_1_s1 (i : L0_3_2_2_1_1_s1.Input)
  | res_3_2_2_1_1_s1 (o : L0_3_2_2_1_1_s1.Output)
  | req_3_2_2_1_2_s1 (i : L0_3_2_2_1_2_s1.Input)
  | res_3_2_2_1_2_s1 (o : L0_3_2_2_1_2_s1.Output)
  | req_3_2_2_1_3_s1 (i : L0_3_2_2_1_3_s1.Input)
  | res_3_2_2_1_3_s1 (o : L0_3_2_2_1_3_s1.Output)
  | req_3_2_2_1_5_1_s1 (i : L0_3_2_2_1_5_1_s1.Input)
  | res_3_2_2_1_5_1_s1 (o : L0_3_2_2_1_5_1_s1.Output)
  | req_3_2_2_1_5_1_s2 (i : L0_3_2_2_1_5_1_s2.Input)
  | res_3_2_2_1_5_1_s2 (o : L0_3_2_2_1_5_1_s2.Output)
  | req_3_2_2_1_s1 (i : L0_3_2_2_1_s1.Input)
  | res_3_2_2_1_s1 (o : L0_3_2_2_1_s1.Output)
  | req_3_2_2_1_s2 (i : L0_3_2_2_1_s2.Input)
  | res_3_2_2_1_s2 (o : L0_3_2_2_1_s2.Output)
  | req_3_2_2_2_1_s1 (i : L0_3_2_2_2_1_s1.Input)
  | res_3_2_2_2_1_s1 (o : L0_3_2_2_2_1_s1.Output)
  | req_3_2_2_2_s1 (i : L0_3_2_2_2_s1.Input)
  | res_3_2_2_2_s1 (o : L0_3_2_2_2_s1.Output)
  | req_3_2_2_3_1_s1 (i : L0_3_2_2_3_1_s1.Input)
  | res_3_2_2_3_1_s1 (o : L0_3_2_2_3_1_s1.Output)
  | req_3_2_2_s2 (i : L0_3_2_2_s2.Input)
  | res_3_2_2_s2 (o : L0_3_2_2_s2.Output)
  | req_3_2_3_1_s1 (i : L0_3_2_3_1_s1.Input)
  | res_3_2_3_1_s1 (o : L0_3_2_3_1_s1.Output)
  | req_3_2_3_1_s3 (i : L0_3_2_3_1_s3.Input)
  | res_3_2_3_1_s3 (o : L0_3_2_3_1_s3.Output)
  | req_3_2_3_1_s4 (i : L0_3_2_3_1_s4.Input)
  | res_3_2_3_1_s4 (o : L0_3_2_3_1_s4.Output)
  | req_3_2_3_2_s1 (i : L0_3_2_3_2_s1.Input)
  | res_3_2_3_2_s1 (o : L0_3_2_3_2_s1.Output)
  | req_3_2_3_3_s1 (i : L0_3_2_3_3_s1.Input)
  | res_3_2_3_3_s1 (o : L0_3_2_3_3_s1.Output)
  | req_3_2_3_3_s2 (i : L0_3_2_3_3_s2.Input)
  | res_3_2_3_3_s2 (o : L0_3_2_3_3_s2.Output)
  | req_3_2_3_s1 (i : L0_3_2_3_s1.Input)
  | res_3_2_3_s1 (o : L0_3_2_3_s1.Output)
  | req_3_2_5_2_s1 (i : L0_3_2_5_2_s1.Input)
  | res_3_2_5_2_s1 (o : L0_3_2_5_2_s1.Output)
  | req_3_2_5_2_s2 (i : L0_3_2_5_2_s2.Input)
  | res_3_2_5_2_s2 (o : L0_3_2_5_2_s2.Output)
  | req_3_2_5_s5 (i : L0_3_2_5_s5.Input)
  | res_3_2_5_s5 (o : L0_3_2_5_s5.Output)
  | req_3_2_5_s6 (i : L0_3_2_5_s6.Input)
  | res_3_2_5_s6 (o : L0_3_2_5_s6.Output)
  | req_3_3_1_4_s2 (i : L0_3_3_1_4_s2.Input)
  | res_3_3_1_4_s2 (o : L0_3_3_1_4_s2.Output)
  | req_3_3_1_6_s2 (i : L0_3_3_1_6_s2.Input)
  | res_3_3_1_6_s2 (o : L0_3_3_1_6_s2.Output)
  | req_3_4_3_s1 (i : L0_3_4_3_s1.Input)
  | res_3_4_3_s1 (o : L0_3_4_3_s1.Output)
  | req_3_4_7_s1 (i : L0_3_4_7_s1.Input)
  | res_3_4_7_s1 (o : L0_3_4_7_s1.Output)
  | req_3_8_4_s1 (i : L0_3_8_4_s1.Input)
  | res_3_8_4_s1 (o : L0_3_8_4_s1.Output)

/-- The system spec of DatumSys: every L0 spec of the group, one case per operation. -/
def DatumSysSystemSpec : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_3_1_1_2_s1 i => ∃ o, m' = .res_3_1_1_2_s1 o ∧ L0_3_1_1_2_s1.Spec.post i o
    | .req_3_10_1_s1 i => ∃ o, m' = .res_3_10_1_s1 o ∧ L0_3_10_1_s1.Spec.post i o
    | .req_3_10_3_s1 i => ∃ o, m' = .res_3_10_3_s1 o ∧ L0_3_10_3_s1.Spec.post i o
    | .req_3_12_6_s1 i => ∃ o, m' = .res_3_12_6_s1 o ∧ L0_3_12_6_s1.Spec.post i o
    | .req_3_12_7_s1 i => ∃ o, m' = .res_3_12_7_s1 o ∧ L0_3_12_7_s1.Spec.post i o
    | .req_3_13_1_s4 i => ∃ o, m' = .res_3_13_1_s4 o ∧ L0_3_13_1_s4.Spec.post i o
    | .req_3_14_s3 i => ∃ o, m' = .res_3_14_s3 o ∧ L0_3_14_s3.Spec.post i o
    | .req_3_14_s5 i => ∃ o, m' = .res_3_14_s5 o ∧ L0_3_14_s5.Spec.post i o
    | .req_3_14_s6 i => ∃ o, m' = .res_3_14_s6 o ∧ L0_3_14_s6.Spec.post i o
    | .req_3_15_1_5_s1 i => ∃ o, m' = .res_3_15_1_5_s1 o ∧ L0_3_15_1_5_s1.Spec.post i o
    | .req_3_2_1_1_1_s2 i => ∃ o, m' = .res_3_2_1_1_1_s2 o ∧ L0_3_2_1_1_1_s2.Spec.post i o
    | .req_3_2_1_s5 i => ∃ o, m' = .res_3_2_1_s5 o ∧ L0_3_2_1_s5.Spec.post i o
    | .req_3_2_1_s6 i => ∃ o, m' = .res_3_2_1_s6 o ∧ L0_3_2_1_s6.Spec.post i o
    | .req_3_2_11_s1 i => ∃ o, m' = .res_3_2_11_s1 o ∧ L0_3_2_11_s1.Spec.post i o
    | .req_3_2_2_1_1_1_s1 i => ∃ o, m' = .res_3_2_2_1_1_1_s1 o ∧ L0_3_2_2_1_1_1_s1.Spec.post i o
    | .req_3_2_2_1_1_s1 i => ∃ o, m' = .res_3_2_2_1_1_s1 o ∧ L0_3_2_2_1_1_s1.Spec.post i o
    | .req_3_2_2_1_2_s1 i => ∃ o, m' = .res_3_2_2_1_2_s1 o ∧ L0_3_2_2_1_2_s1.Spec.post i o
    | .req_3_2_2_1_3_s1 i => ∃ o, m' = .res_3_2_2_1_3_s1 o ∧ L0_3_2_2_1_3_s1.Spec.post i o
    | .req_3_2_2_1_5_1_s1 i => ∃ o, m' = .res_3_2_2_1_5_1_s1 o ∧ L0_3_2_2_1_5_1_s1.Spec.post i o
    | .req_3_2_2_1_5_1_s2 i => ∃ o, m' = .res_3_2_2_1_5_1_s2 o ∧ L0_3_2_2_1_5_1_s2.Spec.post i o
    | .req_3_2_2_1_s1 i => ∃ o, m' = .res_3_2_2_1_s1 o ∧ L0_3_2_2_1_s1.Spec.post i o
    | .req_3_2_2_1_s2 i => ∃ o, m' = .res_3_2_2_1_s2 o ∧ L0_3_2_2_1_s2.Spec.post i o
    | .req_3_2_2_2_1_s1 i => ∃ o, m' = .res_3_2_2_2_1_s1 o ∧ L0_3_2_2_2_1_s1.Spec.post i o
    | .req_3_2_2_2_s1 i => ∃ o, m' = .res_3_2_2_2_s1 o ∧ L0_3_2_2_2_s1.Spec.post i o
    | .req_3_2_2_3_1_s1 i => ∃ o, m' = .res_3_2_2_3_1_s1 o ∧ L0_3_2_2_3_1_s1.Spec.post i o
    | .req_3_2_2_s2 i => ∃ o, m' = .res_3_2_2_s2 o ∧ L0_3_2_2_s2.Spec.post i o
    | .req_3_2_3_1_s1 i => ∃ o, m' = .res_3_2_3_1_s1 o ∧ L0_3_2_3_1_s1.Spec.post i o
    | .req_3_2_3_1_s3 i => ∃ o, m' = .res_3_2_3_1_s3 o ∧ L0_3_2_3_1_s3.Spec.post i o
    | .req_3_2_3_1_s4 i => ∃ o, m' = .res_3_2_3_1_s4 o ∧ L0_3_2_3_1_s4.Spec.post i o
    | .req_3_2_3_2_s1 i => ∃ o, m' = .res_3_2_3_2_s1 o ∧ L0_3_2_3_2_s1.Spec.post i o
    | .req_3_2_3_3_s1 i => ∃ o, m' = .res_3_2_3_3_s1 o ∧ L0_3_2_3_3_s1.Spec.post i o
    | .req_3_2_3_3_s2 i => ∃ o, m' = .res_3_2_3_3_s2 o ∧ L0_3_2_3_3_s2.Spec.post i o
    | .req_3_2_3_s1 i => ∃ o, m' = .res_3_2_3_s1 o ∧ L0_3_2_3_s1.Spec.post i o
    | .req_3_2_5_2_s1 i => ∃ o, m' = .res_3_2_5_2_s1 o ∧ L0_3_2_5_2_s1.Spec.post i o
    | .req_3_2_5_2_s2 i => ∃ o, m' = .res_3_2_5_2_s2 o ∧ L0_3_2_5_2_s2.Spec.post i o
    | .req_3_2_5_s5 i => ∃ o, m' = .res_3_2_5_s5 o ∧ L0_3_2_5_s5.Spec.post i o
    | .req_3_2_5_s6 i => ∃ o, m' = .res_3_2_5_s6 o ∧ L0_3_2_5_s6.Spec.post i o
    | .req_3_3_1_4_s2 i => ∃ o, m' = .res_3_3_1_4_s2 o ∧ L0_3_3_1_4_s2.Spec.post i o
    | .req_3_3_1_6_s2 i => ∃ o, m' = .res_3_3_1_6_s2 o ∧ L0_3_3_1_6_s2.Spec.post i o
    | .req_3_4_3_s1 i => ∃ o, m' = .res_3_4_3_s1 o ∧ L0_3_4_3_s1.Spec.post i o
    | .req_3_4_7_s1 i => ∃ o, m' = .res_3_4_7_s1 o ∧ L0_3_4_7_s1.Spec.post i o
    | .req_3_8_4_s1 i => ∃ o, m' = .res_3_8_4_s1 o ∧ L0_3_8_4_s1.Spec.post i o
    | _ => False

-- ===== component ElapseMicro =====

def ElapseMicro_pre_3_1_1_2_s1 (i : L0_3_1_1_2_s1.Input) : Prop := True
def ElapseMicro_post_3_1_1_2_s1 (i : L0_3_1_1_2_s1.Input) (o : L0_3_1_1_2_s1.Output) : Prop := 
  o.elapsedMicros ≤ 45000000 ∧ 
  (o.elapsedMicros = 0 → False) ∧ 
  (o.elapsedMicros > 0 ↔ True)

def ElapseMicro_pre_3_12_6_s1 (i : L0_3_12_6_s1.Input) : Prop := True
def ElapseMicro_post_3_12_6_s1 (i : L0_3_12_6_s1.Input) (o : L0_3_12_6_s1.Output) : Prop := 
  o.elapsedMicros ≤ 3600000000 ∧
  o.missionPlanned = true ∧
  o.avsPrepared = true ∧
  o.dataTerminalSetUp = true ∧
  o.safetyEquipmentEmplaced = true ∧
  o.avLaunched = true

def ElapseMicro_pre_3_12_7_s1 (i : L0_3_12_7_s1.Input) : Prop := True
def ElapseMicro_post_3_12_7_s1 (i : L0_3_12_7_s1.Input) (o : L0_3_12_7_s1.Output) : Prop := o.elapsedMicros ≤ 259200000000 ∧ o.elapsedMicros ≥ 259199999999

def ElapseMicro_pre_3_2_3_1_s3 (i : L0_3_2_3_1_s3.Input) : Prop := True
def ElapseMicro_post_3_2_3_1_s3 (i : L0_3_2_3_1_s3.Input) (o : L0_3_2_3_1_s3.Output) : Prop := o.elapsedMicros ≤ 86400000000

/-- Component ElapseMicro: owns 3.1.1.2/S1, 3.12.6/S1, 3.12.7/S1, 3.2.3.1/S3. -/
def ElapseMicroContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => ElapseMicro_pre_3_1_1_2_s1 i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => ElapseMicro_pre_3_12_6_s1 i
    | .req_3_12_7_s1 i => ElapseMicro_pre_3_12_7_s1 i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => ElapseMicro_pre_3_2_3_1_s3 i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_1_1_2_s1 i => ∃ o, m' = .res_3_1_1_2_s1 o ∧ ElapseMicro_post_3_1_1_2_s1 i o
    | .req_3_12_6_s1 i => ∃ o, m' = .res_3_12_6_s1 o ∧ ElapseMicro_post_3_12_6_s1 i o
    | .req_3_12_7_s1 i => ∃ o, m' = .res_3_12_7_s1 o ∧ ElapseMicro_post_3_12_7_s1 i o
    | .req_3_2_3_1_s3 i => ∃ o, m' = .res_3_2_3_1_s3 o ∧ ElapseMicro_post_3_2_3_1_s3 i o
    | _ => m' = m

theorem trace_pre_ElapseMicro_3_1_1_2_s1 : ∀ i : L0_3_1_1_2_s1.Input, L0_3_1_1_2_s1.Spec.pre i → ElapseMicro_pre_3_1_1_2_s1 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; done)
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; omega)
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; decide)
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; grind)
  | (unfold ElapseMicro_pre_3_1_1_2_s1 ElapseMicro_post_3_1_1_2_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3])

theorem trace_post_ElapseMicro_3_1_1_2_s1 : ∀ (i : L0_3_1_1_2_s1.Input) (o : L0_3_1_1_2_s1.Output), L0_3_1_1_2_s1.Spec.pre i → ElapseMicro_post_3_1_1_2_s1 i o → L0_3_1_1_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; done)
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; omega)
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; decide)
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; grind)
  | (unfold ElapseMicro_pre_3_1_1_2_s1 ElapseMicro_post_3_1_1_2_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, L0_3_1_1_2_s1.Spec, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3])

theorem trace_pre_ElapseMicro_3_12_6_s1 : ∀ i : L0_3_12_6_s1.Input, L0_3_12_6_s1.Spec.pre i → ElapseMicro_pre_3_12_6_s1 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; done)
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; omega)
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; decide)
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; grind)
  | (unfold ElapseMicro_pre_3_12_6_s1 ElapseMicro_post_3_12_6_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3])

theorem trace_post_ElapseMicro_3_12_6_s1 : ∀ (i : L0_3_12_6_s1.Input) (o : L0_3_12_6_s1.Output), L0_3_12_6_s1.Spec.pre i → ElapseMicro_post_3_12_6_s1 i o → L0_3_12_6_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; done)
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; omega)
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; decide)
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; grind)
  | (unfold ElapseMicro_pre_3_12_6_s1 ElapseMicro_post_3_12_6_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, L0_3_12_6_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3])

theorem trace_pre_ElapseMicro_3_12_7_s1 : ∀ i : L0_3_12_7_s1.Input, L0_3_12_7_s1.Spec.pre i → ElapseMicro_pre_3_12_7_s1 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; done)
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; omega)
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; decide)
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; grind)
  | (unfold ElapseMicro_pre_3_12_7_s1 ElapseMicro_post_3_12_7_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3])

theorem trace_post_ElapseMicro_3_12_7_s1 : ∀ (i : L0_3_12_7_s1.Input) (o : L0_3_12_7_s1.Output), L0_3_12_7_s1.Spec.pre i → ElapseMicro_post_3_12_7_s1 i o → L0_3_12_7_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; done)
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; omega)
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; decide)
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3]; grind)
  | (unfold ElapseMicro_pre_3_12_7_s1 ElapseMicro_post_3_12_7_s1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1, L0_3_12_7_s1.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3])

theorem trace_pre_ElapseMicro_3_2_3_1_s3 : ∀ i : L0_3_2_3_1_s3.Input, L0_3_2_3_1_s3.Spec.pre i → ElapseMicro_pre_3_2_3_1_s3 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1]; done)
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1]; omega)
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1]; decide)
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1]; grind)
  | (unfold ElapseMicro_pre_3_2_3_1_s3 ElapseMicro_post_3_2_3_1_s3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1])

theorem trace_post_ElapseMicro_3_2_3_1_s3 : ∀ (i : L0_3_2_3_1_s3.Input) (o : L0_3_2_3_1_s3.Output), L0_3_2_3_1_s3.Spec.pre i → ElapseMicro_post_3_2_3_1_s3 i o → L0_3_2_3_1_s3.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1]; done)
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1]; omega)
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1]; decide)
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1]; grind)
  | (unfold ElapseMicro_pre_3_2_3_1_s3 ElapseMicro_post_3_2_3_1_s3 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_3_2_3_1_s3, ElapseMicro_post_3_2_3_1_s3, L0_3_2_3_1_s3.Spec, ElapseMicro_pre_3_1_1_2_s1, ElapseMicro_post_3_1_1_2_s1, ElapseMicro_pre_3_12_6_s1, ElapseMicro_post_3_12_6_s1, ElapseMicro_pre_3_12_7_s1, ElapseMicro_post_3_12_7_s1])

-- ===== component Mode =====

def Mode_pre_3_13_1_s4 (i : L0_3_13_1_s4.Input) : Prop := i.mode ≠ "" ∧ i.function ≠ "" ∧ i.capability ≠ ""
def Mode_post_3_13_1_s4 (i : L0_3_13_1_s4.Input) (o : L0_3_13_1_s4.Output) : Prop := o.elapsedMicros ≤ 1000000 ∧ (o.elapsedMicros = 0 ↔ i.mode = "operational" ∧ i.function = "navigation" ∧ i.capability = "sensor" ∧ i.mode = "failure")

def Mode_pre_3_14_s5 (i : L0_3_14_s5.Input) : Prop := i.operator ∨ i.maintainer
def Mode_post_3_14_s5 (i : L0_3_14_s5.Input) (o : L0_3_14_s5.Output) : Prop := 
  (o.trainingCourseware = true ↔ i.operator ∨ i.maintainer) ∧
  (o.flightPerformance = true ↔ o.trainingCourseware) ∧
  (o.capabilities = true ↔ o.trainingCourseware) ∧
  (o.limitations = true ↔ o.trainingCourseware)

def Mode_pre_3_15_1_5_s1 (i : L0_3_15_1_5_s1.Input) : Prop := True
def Mode_post_3_15_1_5_s1 (i : L0_3_15_1_5_s1.Input) (o : L0_3_15_1_5_s1.Output) : Prop := 
  o.transportMode = i.transportMode ∧ o.elapsedMicros ≤ 7200000000

def Mode_pre_3_2_2_1_1_s1 (i : L0_3_2_2_1_1_s1.Input) : Prop := True
def Mode_post_3_2_2_1_1_s1 (i : L0_3_2_2_1_1_s1.Input) (o : L0_3_2_2_1_1_s1.Output) : Prop := 
  o.controlMode = i.mode ∧
  o.emergencyAction = (i.mode = "emergency") ∧
  o.interactiveDisplay = true ∧
  (o.controlMode = "BLOS" → i.mode = "BLOS") ∧
  (o.controlMode = "emergency" → i.mode = "emergency") ∧
  (o.controlMode = "manual" → i.mode = "manual")

def Mode_pre_3_2_2_1_2_s1 (i : L0_3_2_2_1_2_s1.Input) : Prop := True
def Mode_post_3_2_2_1_2_s1 (i : L0_3_2_2_1_2_s1.Input) (o : L0_3_2_2_1_2_s1.Output) : Prop := 
  (o.navigationMethod = i.navigationMethod ∧ o.overrideMode = i.overrideMode) ↔
  (i.overrideMode = true → o.navigationMethod = "manual" ∨ o.navigationMethod = i.navigationMethod) ∧
  (i.overrideMode = false → o.navigationMethod = i.navigationMethod)

def Mode_pre_3_2_2_1_3_s1 (i : L0_3_2_2_1_3_s1.Input) : Prop := True
def Mode_post_3_2_2_1_3_s1 (i : L0_3_2_2_1_3_s1.Input) (o : L0_3_2_2_1_3_s1.Output) : Prop := 
  (o.adtControl.antennaControl = i.adtControl.antennaControl ∨
   (o.adtControl.antennaControl = true ∧ i.adtControl.antennaControl = false)) ∧
  (o.adtControl.transmitterControl = i.adtControl.transmitterControl ∨
   (o.adtControl.transmitterControl = true ∧ i.adtControl.transmitterControl = false)) ∧
  (o.adtControl.receiverControl = i.adtControl.receiverControl ∨
   (o.adtControl.receiverControl = true ∧ i.adtControl.receiverControl = false))

def Mode_pre_3_2_2_1_5_1_s2 (i : L0_3_2_2_1_5_1_s2.Input) : Prop := True
def Mode_post_3_2_2_1_5_1_s2 (i : L0_3_2_2_1_5_1_s2.Input) (o : L0_3_2_2_1_5_1_s2.Output) : Prop := o.estimatedPosition = i.lastKnownPosition + (match i.flightMode with
  | "flight route plan mode" => 100
  | "emergency flight route plan mode" => 200
  | "maintain current heading mode" => 50
  | _ => 0) ∧ o.lolTimer = 60

def Mode_pre_3_2_2_3_1_s1 (i : L0_3_2_2_3_1_s1.Input) : Prop := 
  i.mode ∈ ["acquisition", "autotrack", "search", "manual point", "omni directional", "directional"] ∧
  (i.mode ≠ "acquisition" ∨ i.antennaPointing) ∧
  (i.mode ≠ "manual point" ∨ i.transmitterControl) ∧
  (i.mode ≠ "manual point" ∨ i.receiverControl) ∧
  i.mode ≠ "acquisition" ∨ i.secondAntennaAvailable ∧
  i.mode ≠ "acquisition" ∨ i.satcomCapability

def Mode_post_3_2_2_3_1_s1 (i : L0_3_2_2_3_1_s1.Input) (o : L0_3_2_2_3_1_s1.Output) : Prop := 
  o.selectedMode = i.mode ∧
  o.antennaPointing = i.antennaPointing ∧
  o.transmitterControl = i.transmitterControl ∧
  o.receiverControl = i.receiverControl ∧
  o.secondAntenna = i.secondAntennaAvailable ∧
  o.satcom = i.satcomCapability

/-- Component Mode: owns 3.13.1/S4, 3.14/S5, 3.15.1.5/S1, 3.2.2.1.1/S1, 3.2.2.1.2/S1, 3.2.2.1.3/S1, 3.2.2.1.5.1/S2, 3.2.2.3.1/S1. -/
def ModeContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => Mode_pre_3_13_1_s4 i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => Mode_pre_3_14_s5 i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => Mode_pre_3_15_1_5_s1 i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => Mode_pre_3_2_2_1_1_s1 i
    | .req_3_2_2_1_2_s1 i => Mode_pre_3_2_2_1_2_s1 i
    | .req_3_2_2_1_3_s1 i => Mode_pre_3_2_2_1_3_s1 i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => Mode_pre_3_2_2_1_5_1_s2 i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => Mode_pre_3_2_2_3_1_s1 i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_13_1_s4 i => ∃ o, m' = .res_3_13_1_s4 o ∧ Mode_post_3_13_1_s4 i o
    | .req_3_14_s5 i => ∃ o, m' = .res_3_14_s5 o ∧ Mode_post_3_14_s5 i o
    | .req_3_15_1_5_s1 i => ∃ o, m' = .res_3_15_1_5_s1 o ∧ Mode_post_3_15_1_5_s1 i o
    | .req_3_2_2_1_1_s1 i => ∃ o, m' = .res_3_2_2_1_1_s1 o ∧ Mode_post_3_2_2_1_1_s1 i o
    | .req_3_2_2_1_2_s1 i => ∃ o, m' = .res_3_2_2_1_2_s1 o ∧ Mode_post_3_2_2_1_2_s1 i o
    | .req_3_2_2_1_3_s1 i => ∃ o, m' = .res_3_2_2_1_3_s1 o ∧ Mode_post_3_2_2_1_3_s1 i o
    | .req_3_2_2_1_5_1_s2 i => ∃ o, m' = .res_3_2_2_1_5_1_s2 o ∧ Mode_post_3_2_2_1_5_1_s2 i o
    | .req_3_2_2_3_1_s1 i => ∃ o, m' = .res_3_2_2_3_1_s1 o ∧ Mode_post_3_2_2_3_1_s1 i o
    | _ => m' = m

theorem trace_pre_Mode_3_13_1_s4 : ∀ i : L0_3_13_1_s4.Input, L0_3_13_1_s4.Spec.pre i → Mode_pre_3_13_1_s4 i := by
  intros
  first
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_13_1_s4 Mode_post_3_13_1_s4 at *; simp_all; done)
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_post_Mode_3_13_1_s4 : ∀ (i : L0_3_13_1_s4.Input) (o : L0_3_13_1_s4.Output), L0_3_13_1_s4.Spec.pre i → Mode_post_3_13_1_s4 i o → L0_3_13_1_s4.Spec.post i o := by
  intros
  first
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_13_1_s4 Mode_post_3_13_1_s4 at *; simp_all; done)
  | (simp_all [Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, L0_3_13_1_s4.Spec, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_pre_Mode_3_14_s5 : ∀ i : L0_3_14_s5.Input, L0_3_14_s5.Spec.pre i → Mode_pre_3_14_s5 i := by
  intros
  first
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_14_s5 Mode_post_3_14_s5 at *; simp_all; done)
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_post_Mode_3_14_s5 : ∀ (i : L0_3_14_s5.Input) (o : L0_3_14_s5.Output), L0_3_14_s5.Spec.pre i → Mode_post_3_14_s5 i o → L0_3_14_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_14_s5 Mode_post_3_14_s5 at *; simp_all; done)
  | (simp_all [Mode_pre_3_14_s5, Mode_post_3_14_s5, L0_3_14_s5.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_pre_Mode_3_15_1_5_s1 : ∀ i : L0_3_15_1_5_s1.Input, L0_3_15_1_5_s1.Spec.pre i → Mode_pre_3_15_1_5_s1 i := by
  intros
  first
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_15_1_5_s1 Mode_post_3_15_1_5_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_post_Mode_3_15_1_5_s1 : ∀ (i : L0_3_15_1_5_s1.Input) (o : L0_3_15_1_5_s1.Output), L0_3_15_1_5_s1.Spec.pre i → Mode_post_3_15_1_5_s1 i o → L0_3_15_1_5_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_15_1_5_s1 Mode_post_3_15_1_5_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, L0_3_15_1_5_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_pre_Mode_3_2_2_1_1_s1 : ∀ i : L0_3_2_2_1_1_s1.Input, L0_3_2_2_1_1_s1.Spec.pre i → Mode_pre_3_2_2_1_1_s1 i := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_2_2_1_1_s1 Mode_post_3_2_2_1_1_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_post_Mode_3_2_2_1_1_s1 : ∀ (i : L0_3_2_2_1_1_s1.Input) (o : L0_3_2_2_1_1_s1.Output), L0_3_2_2_1_1_s1.Spec.pre i → Mode_post_3_2_2_1_1_s1 i o → L0_3_2_2_1_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_2_2_1_1_s1 Mode_post_3_2_2_1_1_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, L0_3_2_2_1_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_pre_Mode_3_2_2_1_2_s1 : ∀ i : L0_3_2_2_1_2_s1.Input, L0_3_2_2_1_2_s1.Spec.pre i → Mode_pre_3_2_2_1_2_s1 i := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_2_2_1_2_s1 Mode_post_3_2_2_1_2_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_post_Mode_3_2_2_1_2_s1 : ∀ (i : L0_3_2_2_1_2_s1.Input) (o : L0_3_2_2_1_2_s1.Output), L0_3_2_2_1_2_s1.Spec.pre i → Mode_post_3_2_2_1_2_s1 i o → L0_3_2_2_1_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_2_2_1_2_s1 Mode_post_3_2_2_1_2_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, L0_3_2_2_1_2_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_pre_Mode_3_2_2_1_3_s1 : ∀ i : L0_3_2_2_1_3_s1.Input, L0_3_2_2_1_3_s1.Spec.pre i → Mode_pre_3_2_2_1_3_s1 i := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_2_2_1_3_s1 Mode_post_3_2_2_1_3_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_post_Mode_3_2_2_1_3_s1 : ∀ (i : L0_3_2_2_1_3_s1.Input) (o : L0_3_2_2_1_3_s1.Output), L0_3_2_2_1_3_s1.Spec.pre i → Mode_post_3_2_2_1_3_s1 i o → L0_3_2_2_1_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_2_2_1_3_s1 Mode_post_3_2_2_1_3_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, L0_3_2_2_1_3_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_pre_Mode_3_2_2_1_5_1_s2 : ∀ i : L0_3_2_2_1_5_1_s2.Input, L0_3_2_2_1_5_1_s2.Spec.pre i → Mode_pre_3_2_2_1_5_1_s2 i := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_2_2_1_5_1_s2 Mode_post_3_2_2_1_5_1_s2 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_post_Mode_3_2_2_1_5_1_s2 : ∀ (i : L0_3_2_2_1_5_1_s2.Input) (o : L0_3_2_2_1_5_1_s2.Output), L0_3_2_2_1_5_1_s2.Spec.pre i → Mode_post_3_2_2_1_5_1_s2 i o → L0_3_2_2_1_5_1_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; done)
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; omega)
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; decide)
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1]; grind)
  | (unfold Mode_pre_3_2_2_1_5_1_s2 Mode_post_3_2_2_1_5_1_s2 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2, L0_3_2_2_1_5_1_s2.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1])

theorem trace_pre_Mode_3_2_2_3_1_s1 : ∀ i : L0_3_2_2_3_1_s1.Input, L0_3_2_2_3_1_s1.Spec.pre i → Mode_pre_3_2_2_3_1_s1 i := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2]; done)
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2]; omega)
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2]; decide)
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2]; grind)
  | (unfold Mode_pre_3_2_2_3_1_s1 Mode_post_3_2_2_3_1_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2])

theorem trace_post_Mode_3_2_2_3_1_s1 : ∀ (i : L0_3_2_2_3_1_s1.Input) (o : L0_3_2_2_3_1_s1.Output), L0_3_2_2_3_1_s1.Spec.pre i → Mode_post_3_2_2_3_1_s1 i o → L0_3_2_2_3_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2]; done)
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2]; omega)
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2]; decide)
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2]; grind)
  | (unfold Mode_pre_3_2_2_3_1_s1 Mode_post_3_2_2_3_1_s1 at *; simp_all; done)
  | (simp_all [Mode_pre_3_2_2_3_1_s1, Mode_post_3_2_2_3_1_s1, L0_3_2_2_3_1_s1.Spec, Mode_pre_3_13_1_s4, Mode_post_3_13_1_s4, Mode_pre_3_14_s5, Mode_post_3_14_s5, Mode_pre_3_15_1_5_s1, Mode_post_3_15_1_5_s1, Mode_pre_3_2_2_1_1_s1, Mode_post_3_2_2_1_1_s1, Mode_pre_3_2_2_1_2_s1, Mode_post_3_2_2_1_2_s1, Mode_pre_3_2_2_1_3_s1, Mode_post_3_2_2_1_3_s1, Mode_pre_3_2_2_1_5_1_s2, Mode_post_3_2_2_1_5_1_s2])

-- ===== component Datum =====

def Datum_pre_3_10_1_s1 (i : L0_3_10_1_s1.Input) : Prop := 
  i.videoData.Nodup ∧ i.telemetryData.Nodup ∧ i.missionPlan ≠ "" ∧
  i.payloadStatus ≠ "" ∧ i.avStatus ≠ "" ∧ i.dataLinks.Nodup

def Datum_post_3_10_1_s1 (i : L0_3_10_1_s1.Input) (o : L0_3_10_1_s1.Output) : Prop := 
  o.processedVideoData = i.videoData ∧
  o.processedTelemetryData = i.telemetryData ∧
  o.missionPlanStatus = "planned" ∧
  o.payloadControlStatus = "controlled" ∧
  o.avControlStatus = "controlled" ∧
  o.dataLinkControlStatus = "controlled"

def Datum_pre_3_2_1_s6 (i : L0_3_2_1_s6.Input) : Prop := i.missionPlan ≠ ""
def Datum_post_3_2_1_s6 (i : L0_3_2_1_s6.Input) (o : L0_3_2_1_s6.Output) : Prop := 
  (o.valid = true ↔
    i.altitudeConstraints.Nodup ∧
    i.payloadConstraints.Nodup ∧
    i.dataLinkRangeConstraints.Nodup ∧
    i.airspaceRestrictions.Nodup ∧
    i.fuelLimitations.Nodup ∧
    i.threatConstraints.Nodup ∧
    i.dataLinkTerrainMasking.Nodup ∧
    i.lolPlan.Nodup) ∧
  (o.valid = false →
    o.discrepancies.length > 0 ∧
    o.override = false) ∧
  o.lolDelayTimer = i.lolDelayTimer

def Datum_pre_3_2_2_1_5_1_s1 (i : L0_3_2_2_1_5_1_s1.Input) : Prop := True
def Datum_post_3_2_2_1_5_1_s1 (i : L0_3_2_2_1_5_1_s1.Input) (o : L0_3_2_2_1_5_1_s1.Output) : Prop := 
  o.avStatus = i.avLocation ∧
  o.flightAndAvionicsStatus = i.flightStatus ++ " " ++ i.avionicsStatus ∧
  o.remainingFuel = i.remainingFuel ∧
  o.flowRate = i.flowRate ∧
  o.bingoFuel = i.bingoFuel ∧
  (o.lastKnownValuesTime = i.dataLinkInterruptionTime ↔
   i.dataLinkInterruptionTime.isSome ∧
   o.avStatus = i.avLocation ∧
   o.flightAndAvionicsStatus = i.flightStatus ++ " " ++ i.avionicsStatus)

def Datum_pre_3_2_2_2_s1 (i : L0_3_2_2_2_s1.Input) : Prop := true
def Datum_post_3_2_2_2_s1 (i : L0_3_2_2_2_s1.Input) (o : L0_3_2_2_2_s1.Output) : Prop := o.tcsId = i.tcsId ∧ o.payloadId = i.payloadId ∧ (o.status = "Data received" ↔ i.data ≠ "") ∧ (o.status = "Control sent" ↔ i.data ≠ "")

def Datum_pre_3_2_3_s1 (i : L0_3_2_3_s1.Input) : Prop := i.operation ∈ ["receive", "process", "display", "exploit"]
def Datum_post_3_2_3_s1 (i : L0_3_2_3_s1.Input) (o : L0_3_2_3_s1.Output) : Prop := 
  (o.success = true ↔
    (i.operation = "receive" → i.data ≠ "" ∧ i.data.length ≤ 1000) ∧
    (i.operation = "process" → i.data ≠ "" ∧ i.data.length ≤ 1000) ∧
    (i.operation = "display" → i.data ≠ "" ∧ i.data.length ≤ 1000) ∧
    (i.operation = "exploit" → i.data ≠ "" ∧ i.data.length ≤ 1000))

/-- Component Datum: owns 3.10.1/S1, 3.2.1/S6, 3.2.2.1.5.1/S1, 3.2.2.2/S1, 3.2.3/S1. -/
def DatumContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => Datum_pre_3_10_1_s1 i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => Datum_pre_3_2_1_s6 i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => Datum_pre_3_2_2_1_5_1_s1 i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => Datum_pre_3_2_2_2_s1 i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => Datum_pre_3_2_3_s1 i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_10_1_s1 i => ∃ o, m' = .res_3_10_1_s1 o ∧ Datum_post_3_10_1_s1 i o
    | .req_3_2_1_s6 i => ∃ o, m' = .res_3_2_1_s6 o ∧ Datum_post_3_2_1_s6 i o
    | .req_3_2_2_1_5_1_s1 i => ∃ o, m' = .res_3_2_2_1_5_1_s1 o ∧ Datum_post_3_2_2_1_5_1_s1 i o
    | .req_3_2_2_2_s1 i => ∃ o, m' = .res_3_2_2_2_s1 o ∧ Datum_post_3_2_2_2_s1 i o
    | .req_3_2_3_s1 i => ∃ o, m' = .res_3_2_3_s1 o ∧ Datum_post_3_2_3_s1 i o
    | _ => m' = m

theorem trace_pre_Datum_3_10_1_s1 : ∀ i : L0_3_10_1_s1.Input, L0_3_10_1_s1.Spec.pre i → Datum_pre_3_10_1_s1 i := by
  intros
  first
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; done)
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; omega)
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; decide)
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; grind)
  | (unfold Datum_pre_3_10_1_s1 Datum_post_3_10_1_s1 at *; simp_all; done)
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1])

theorem trace_post_Datum_3_10_1_s1 : ∀ (i : L0_3_10_1_s1.Input) (o : L0_3_10_1_s1.Output), L0_3_10_1_s1.Spec.pre i → Datum_post_3_10_1_s1 i o → L0_3_10_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; done)
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; omega)
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; decide)
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; grind)
  | (unfold Datum_pre_3_10_1_s1 Datum_post_3_10_1_s1 at *; simp_all; done)
  | (simp_all [Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, L0_3_10_1_s1.Spec, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1])

theorem trace_pre_Datum_3_2_1_s6 : ∀ i : L0_3_2_1_s6.Input, L0_3_2_1_s6.Spec.pre i → Datum_pre_3_2_1_s6 i := by
  intros
  first
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; done)
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; omega)
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; decide)
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; grind)
  | (unfold Datum_pre_3_2_1_s6 Datum_post_3_2_1_s6 at *; simp_all; done)
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1])

theorem trace_post_Datum_3_2_1_s6 : ∀ (i : L0_3_2_1_s6.Input) (o : L0_3_2_1_s6.Output), L0_3_2_1_s6.Spec.pre i → Datum_post_3_2_1_s6 i o → L0_3_2_1_s6.Spec.post i o := by
  intros
  first
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; done)
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; omega)
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; decide)
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; grind)
  | (unfold Datum_pre_3_2_1_s6 Datum_post_3_2_1_s6 at *; simp_all; done)
  | (simp_all [Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, L0_3_2_1_s6.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1])

theorem trace_pre_Datum_3_2_2_1_5_1_s1 : ∀ i : L0_3_2_2_1_5_1_s1.Input, L0_3_2_2_1_5_1_s1.Spec.pre i → Datum_pre_3_2_2_1_5_1_s1 i := by
  intros
  first
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; done)
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; omega)
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; decide)
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; grind)
  | (unfold Datum_pre_3_2_2_1_5_1_s1 Datum_post_3_2_2_1_5_1_s1 at *; simp_all; done)
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1])

theorem trace_post_Datum_3_2_2_1_5_1_s1 : ∀ (i : L0_3_2_2_1_5_1_s1.Input) (o : L0_3_2_2_1_5_1_s1.Output), L0_3_2_2_1_5_1_s1.Spec.pre i → Datum_post_3_2_2_1_5_1_s1 i o → L0_3_2_2_1_5_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; done)
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; omega)
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; decide)
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; grind)
  | (unfold Datum_pre_3_2_2_1_5_1_s1 Datum_post_3_2_2_1_5_1_s1 at *; simp_all; done)
  | (simp_all [Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, L0_3_2_2_1_5_1_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1])

theorem trace_pre_Datum_3_2_2_2_s1 : ∀ i : L0_3_2_2_2_s1.Input, L0_3_2_2_2_s1.Spec.pre i → Datum_pre_3_2_2_2_s1 i := by
  intros
  first
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; done)
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; omega)
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; decide)
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; grind)
  | (unfold Datum_pre_3_2_2_2_s1 Datum_post_3_2_2_2_s1 at *; simp_all; done)
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1])

theorem trace_post_Datum_3_2_2_2_s1 : ∀ (i : L0_3_2_2_2_s1.Input) (o : L0_3_2_2_2_s1.Output), L0_3_2_2_2_s1.Spec.pre i → Datum_post_3_2_2_2_s1 i o → L0_3_2_2_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; done)
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; omega)
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; decide)
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1]; grind)
  | (unfold Datum_pre_3_2_2_2_s1 Datum_post_3_2_2_2_s1 at *; simp_all; done)
  | (simp_all [Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1, L0_3_2_2_2_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1])

theorem trace_pre_Datum_3_2_3_s1 : ∀ i : L0_3_2_3_s1.Input, L0_3_2_3_s1.Spec.pre i → Datum_pre_3_2_3_s1 i := by
  intros
  first
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1]; done)
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1]; omega)
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1]; decide)
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1]; grind)
  | (unfold Datum_pre_3_2_3_s1 Datum_post_3_2_3_s1 at *; simp_all; done)
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1])

theorem trace_post_Datum_3_2_3_s1 : ∀ (i : L0_3_2_3_s1.Input) (o : L0_3_2_3_s1.Output), L0_3_2_3_s1.Spec.pre i → Datum_post_3_2_3_s1 i o → L0_3_2_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1]; done)
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1]; omega)
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1]; decide)
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1]; grind)
  | (unfold Datum_pre_3_2_3_s1 Datum_post_3_2_3_s1 at *; simp_all; done)
  | (simp_all [Datum_pre_3_2_3_s1, Datum_post_3_2_3_s1, L0_3_2_3_s1.Spec, Datum_pre_3_10_1_s1, Datum_post_3_10_1_s1, Datum_pre_3_2_1_s6, Datum_post_3_2_1_s6, Datum_pre_3_2_2_1_5_1_s1, Datum_post_3_2_2_1_5_1_s1, Datum_pre_3_2_2_2_s1, Datum_post_3_2_2_2_s1])

-- ===== component Datum2 =====

def Datum2_pre_3_10_3_s1 (i : L0_3_10_3_s1.Input) : Prop := i.videoData.Nodup ∧ i.telemetry.Nodup ∧ i.missionPlan ≠ ""
def Datum2_post_3_10_3_s1 (i : L0_3_10_3_s1.Input) (o : L0_3_10_3_s1.Output) : Prop := 
  (o.processedVideoData = i.videoData ∧
   o.processedTelemetry = i.telemetry ∧
   o.missionPlanStatus = "planned" ∧
   o.payloadStatus = "monitored and controlled" ∧
   o.avStatus = "monitored and controlled" ∧
   o.dataLinksStatus = "monitored and controlled") ↔
  (i.videoData.Nodup ∧ i.telemetry.Nodup ∧ i.missionPlan ≠ "")

def Datum2_pre_3_2_11_s1 (i : L0_3_2_11_s1.Input) : Prop := i.operatorPassword ≠ ""
def Datum2_post_3_2_11_s1 (i : L0_3_2_11_s1.Input) (o : L0_3_2_11_s1.Output) : Prop := o.success = true ↔
  i.operatorPassword = "authorized" ∧
  (i.mediaType = "CD-ROM" ∨ i.mediaType = "other storage device") ∧
  (i.mediaData = "NIMA DTED" ∨ i.mediaData = "NIMA DFAD" ∨
   i.mediaData = "Arc Digitized Raster Graphic" ∨ i.mediaData = "scanned hard copy maps" ∨
   i.mediaData = "vector format" ∨ i.mediaData = "Compressed ADRG (CADRG) maps")

def Datum2_pre_3_2_2_1_s2 (i : L0_3_2_2_1_s2.Input) : Prop := 
  i.avTelemetryData.Nodup ∧ i.avIdentification ≠ ""

def Datum2_post_3_2_2_1_s2 (i : L0_3_2_2_1_s2.Input) (o : L0_3_2_2_1_s2.Output) : Prop := 
  (o.avFlightMode = true ↔ i.avFlightCommands.Nodup) ∧
  (o.avTelemetryMode = true ↔ i.avTelemetryData.Nodup) ∧
  (o.avIffMode = true ↔ i.avIdentification ≠ "") ∧
  (o.avPresetLimits = i.presetLimits)

def Datum2_pre_3_2_3_3_s1 (i : L0_3_2_3_3_s1.Input) : Prop := i.payloadData ≠ ""
def Datum2_post_3_2_3_3_s1 (i : L0_3_2_3_3_s1.Input) (o : L0_3_2_3_3_s1.Output) : Prop := 
  (o.enhancedImage ≠ "" ↔ i.payloadData ≠ "" ∧ i.spotObjective ∨ i.missionObjective) ∧
  (o.annotation ≠ "" ↔ i.payloadData ≠ "" ∧ i.spotObjective ∨ i.missionObjective) ∧
  (o.report ≠ "" ↔ i.payloadData ≠ "" ∧ i.spotObjective ∨ i.missionObjective)

def Datum2_pre_3_3_1_4_s2 (i : L0_3_3_1_4_s2.Input) : Prop := i.data ≠ []
def Datum2_post_3_3_1_4_s2 (i : L0_3_3_1_4_s2.Input) (o : L0_3_3_1_4_s2.Output) : Prop := o.transferred = true ↔
  (i.data.length = 0 → o.transferred = false) ∧
  (i.data.length > 0 →
    ∃ transferredData ∈ i.data, transferredData ∈ i.data ∧
    (transferredData = "digital data" ∨ transferredData = "digital imagery"))

def Datum2_pre_3_3_1_6_s2 (i : L0_3_3_1_6_s2.Input) : Prop := i.locationData.Nodup
def Datum2_post_3_3_1_6_s2 (i : L0_3_3_1_6_s2.Input) (o : L0_3_3_1_6_s2.Output) : Prop := o.geopositionalData.Nodup ∧ (∀ loc ∈ i.locationData, ∃ gp ∈ o.geopositionalData, gp = loc) ∧ (o.geopositionalData.length = i.locationData.length) ∧ (o.geopositionalData = i.locationData → o.geopositionalData = [])

/-- Component Datum2: owns 3.10.3/S1, 3.2.11/S1, 3.2.2.1/S2, 3.2.3.3/S1, 3.3.1.4/S2, 3.3.1.6/S2. -/
def Datum2Contract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => Datum2_pre_3_10_3_s1 i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => Datum2_pre_3_2_11_s1 i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => Datum2_pre_3_2_2_1_s2 i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => Datum2_pre_3_2_3_3_s1 i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => Datum2_pre_3_3_1_4_s2 i
    | .req_3_3_1_6_s2 i => Datum2_pre_3_3_1_6_s2 i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_10_3_s1 i => ∃ o, m' = .res_3_10_3_s1 o ∧ Datum2_post_3_10_3_s1 i o
    | .req_3_2_11_s1 i => ∃ o, m' = .res_3_2_11_s1 o ∧ Datum2_post_3_2_11_s1 i o
    | .req_3_2_2_1_s2 i => ∃ o, m' = .res_3_2_2_1_s2 o ∧ Datum2_post_3_2_2_1_s2 i o
    | .req_3_2_3_3_s1 i => ∃ o, m' = .res_3_2_3_3_s1 o ∧ Datum2_post_3_2_3_3_s1 i o
    | .req_3_3_1_4_s2 i => ∃ o, m' = .res_3_3_1_4_s2 o ∧ Datum2_post_3_3_1_4_s2 i o
    | .req_3_3_1_6_s2 i => ∃ o, m' = .res_3_3_1_6_s2 o ∧ Datum2_post_3_3_1_6_s2 i o
    | _ => m' = m

theorem trace_pre_Datum2_3_10_3_s1 : ∀ i : L0_3_10_3_s1.Input, L0_3_10_3_s1.Spec.pre i → Datum2_pre_3_10_3_s1 i := by
  intros
  first
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_10_3_s1 Datum2_post_3_10_3_s1 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_post_Datum2_3_10_3_s1 : ∀ (i : L0_3_10_3_s1.Input) (o : L0_3_10_3_s1.Output), L0_3_10_3_s1.Spec.pre i → Datum2_post_3_10_3_s1 i o → L0_3_10_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_10_3_s1 Datum2_post_3_10_3_s1 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, L0_3_10_3_s1.Spec, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_pre_Datum2_3_2_11_s1 : ∀ i : L0_3_2_11_s1.Input, L0_3_2_11_s1.Spec.pre i → Datum2_pre_3_2_11_s1 i := by
  intros
  first
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_2_11_s1 Datum2_post_3_2_11_s1 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_post_Datum2_3_2_11_s1 : ∀ (i : L0_3_2_11_s1.Input) (o : L0_3_2_11_s1.Output), L0_3_2_11_s1.Spec.pre i → Datum2_post_3_2_11_s1 i o → L0_3_2_11_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_2_11_s1 Datum2_post_3_2_11_s1 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, L0_3_2_11_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_pre_Datum2_3_2_2_1_s2 : ∀ i : L0_3_2_2_1_s2.Input, L0_3_2_2_1_s2.Spec.pre i → Datum2_pre_3_2_2_1_s2 i := by
  intros
  first
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_2_2_1_s2 Datum2_post_3_2_2_1_s2 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_post_Datum2_3_2_2_1_s2 : ∀ (i : L0_3_2_2_1_s2.Input) (o : L0_3_2_2_1_s2.Output), L0_3_2_2_1_s2.Spec.pre i → Datum2_post_3_2_2_1_s2 i o → L0_3_2_2_1_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_2_2_1_s2 Datum2_post_3_2_2_1_s2 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, L0_3_2_2_1_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_pre_Datum2_3_2_3_3_s1 : ∀ i : L0_3_2_3_3_s1.Input, L0_3_2_3_3_s1.Spec.pre i → Datum2_pre_3_2_3_3_s1 i := by
  intros
  first
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_2_3_3_s1 Datum2_post_3_2_3_3_s1 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_post_Datum2_3_2_3_3_s1 : ∀ (i : L0_3_2_3_3_s1.Input) (o : L0_3_2_3_3_s1.Output), L0_3_2_3_3_s1.Spec.pre i → Datum2_post_3_2_3_3_s1 i o → L0_3_2_3_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_2_3_3_s1 Datum2_post_3_2_3_3_s1 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, L0_3_2_3_3_s1.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_pre_Datum2_3_3_1_4_s2 : ∀ i : L0_3_3_1_4_s2.Input, L0_3_3_1_4_s2.Spec.pre i → Datum2_pre_3_3_1_4_s2 i := by
  intros
  first
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_3_1_4_s2 Datum2_post_3_3_1_4_s2 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_post_Datum2_3_3_1_4_s2 : ∀ (i : L0_3_3_1_4_s2.Input) (o : L0_3_3_1_4_s2.Output), L0_3_3_1_4_s2.Spec.pre i → Datum2_post_3_3_1_4_s2 i o → L0_3_3_1_4_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; done)
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; omega)
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; decide)
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2]; grind)
  | (unfold Datum2_pre_3_3_1_4_s2 Datum2_post_3_3_1_4_s2 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2, L0_3_3_1_4_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2])

theorem trace_pre_Datum2_3_3_1_6_s2 : ∀ i : L0_3_3_1_6_s2.Input, L0_3_3_1_6_s2.Spec.pre i → Datum2_pre_3_3_1_6_s2 i := by
  intros
  first
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2]; done)
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2]; omega)
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2]; decide)
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2]; grind)
  | (unfold Datum2_pre_3_3_1_6_s2 Datum2_post_3_3_1_6_s2 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2])

theorem trace_post_Datum2_3_3_1_6_s2 : ∀ (i : L0_3_3_1_6_s2.Input) (o : L0_3_3_1_6_s2.Output), L0_3_3_1_6_s2.Spec.pre i → Datum2_post_3_3_1_6_s2 i o → L0_3_3_1_6_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2]; done)
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2]; omega)
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2]; decide)
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2]; grind)
  | (unfold Datum2_pre_3_3_1_6_s2 Datum2_post_3_3_1_6_s2 at *; simp_all; done)
  | (simp_all [Datum2_pre_3_3_1_6_s2, Datum2_post_3_3_1_6_s2, L0_3_3_1_6_s2.Spec, Datum2_pre_3_10_3_s1, Datum2_post_3_10_3_s1, Datum2_pre_3_2_11_s1, Datum2_post_3_2_11_s1, Datum2_pre_3_2_2_1_s2, Datum2_post_3_2_2_1_s2, Datum2_pre_3_2_3_3_s1, Datum2_post_3_2_3_3_s1, Datum2_pre_3_3_1_4_s2, Datum2_post_3_3_1_4_s2])

-- ===== component ImageryDatum =====

def ImageryDatum_pre_3_2_3_1_s4 (i : L0_3_2_3_1_s4.Input) : Prop := 
  i.imageryData ≠ "" ∧
  i.telemetryData ≠ "" ∧
  i.imageryData.toList.all (fun c => c.isAlphanum) = true

def ImageryDatum_post_3_2_3_1_s4 (i : L0_3_2_3_1_s4.Input) (o : L0_3_2_3_1_s4.Output) : Prop := 
  o.imageryData = i.imageryData ∧
  o.telemetryData = i.telemetryData ∧
  o.annotations.length > 0 ∧
  (o.annotations.length = 1 ↔ o.annotations = ["12345"]) ∧
  (o.annotations.length > 1 → 
    o.annotations.all (fun a => a.all (fun c => c.isAlphanum) = true) = true)

def ImageryDatum_pre_3_2_3_2_s1 (i : L0_3_2_3_2_s1.Input) : Prop := i.imageryData.live ∨ i.imageryData.image ≠ ""
def ImageryDatum_post_3_2_3_2_s1 (i : L0_3_2_3_2_s1.Input) (o : L0_3_2_3_2_s1.Output) : Prop := 
  (o.imageryData.live = i.imageryData.live ∧
   o.imageryData.image = i.imageryData.image ∧
   o.annotation = i.annotation ∨
   (o.annotation = none ∧ i.annotation = some "")
  ) ∧
  (o.overlay = i.overlay ∨
   (o.overlay = none ∧ i.overlay = some "")
  ) ∧
  (o.imageryData.live = true → o.annotation = i.annotation) ∧
  (o.imageryData.live = false → o.annotation = none) ∧
  (o.imageryData.live = true → o.overlay = i.overlay) ∧
  (o.imageryData.live = false → o.overlay = none)

def ImageryDatum_pre_3_4_7_s1 (i : L0_3_4_7_s1.Input) : Prop := i.data ≠ "" ∨ i.image ≠ ""
def ImageryDatum_post_3_4_7_s1 (i : L0_3_4_7_s1.Input) (o : L0_3_4_7_s1.Output) : Prop := o.success ↔
  (i.data ≠ "" →
    (i.image = "" →
      -- The TCS accesses the data storage device and transfers the digital data
      true
    ) ∧
    (i.image ≠ "" →
      -- The TCS accesses the data storage device and transfers both digital data and digital imagery
      true
    )
  ) ∧
  (i.data = "" →
    (i.image = "" →
      -- The TCS accesses the data storage device and does not transfer any data
      true
    )
  )

/-- Component ImageryDatum: owns 3.2.3.1/S4, 3.2.3.2/S1, 3.4.7/S1. -/
def ImageryDatumContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => ImageryDatum_pre_3_2_3_1_s4 i
    | .req_3_2_3_2_s1 i => ImageryDatum_pre_3_2_3_2_s1 i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => ImageryDatum_pre_3_4_7_s1 i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_2_3_1_s4 i => ∃ o, m' = .res_3_2_3_1_s4 o ∧ ImageryDatum_post_3_2_3_1_s4 i o
    | .req_3_2_3_2_s1 i => ∃ o, m' = .res_3_2_3_2_s1 o ∧ ImageryDatum_post_3_2_3_2_s1 i o
    | .req_3_4_7_s1 i => ∃ o, m' = .res_3_4_7_s1 o ∧ ImageryDatum_post_3_4_7_s1 i o
    | _ => m' = m

theorem trace_pre_ImageryDatum_3_2_3_1_s4 : ∀ i : L0_3_2_3_1_s4.Input, L0_3_2_3_1_s4.Spec.pre i → ImageryDatum_pre_3_2_3_1_s4 i := by
  intros
  first
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; done)
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; omega)
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; decide)
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; grind)
  | (unfold ImageryDatum_pre_3_2_3_1_s4 ImageryDatum_post_3_2_3_1_s4 at *; simp_all; done)
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1])

theorem trace_post_ImageryDatum_3_2_3_1_s4 : ∀ (i : L0_3_2_3_1_s4.Input) (o : L0_3_2_3_1_s4.Output), L0_3_2_3_1_s4.Spec.pre i → ImageryDatum_post_3_2_3_1_s4 i o → L0_3_2_3_1_s4.Spec.post i o := by
  intros
  first
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; done)
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; omega)
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; decide)
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; grind)
  | (unfold ImageryDatum_pre_3_2_3_1_s4 ImageryDatum_post_3_2_3_1_s4 at *; simp_all; done)
  | (simp_all [ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, L0_3_2_3_1_s4.Spec, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1])

theorem trace_pre_ImageryDatum_3_2_3_2_s1 : ∀ i : L0_3_2_3_2_s1.Input, L0_3_2_3_2_s1.Spec.pre i → ImageryDatum_pre_3_2_3_2_s1 i := by
  intros
  first
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; done)
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; omega)
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; decide)
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; grind)
  | (unfold ImageryDatum_pre_3_2_3_2_s1 ImageryDatum_post_3_2_3_2_s1 at *; simp_all; done)
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1])

theorem trace_post_ImageryDatum_3_2_3_2_s1 : ∀ (i : L0_3_2_3_2_s1.Input) (o : L0_3_2_3_2_s1.Output), L0_3_2_3_2_s1.Spec.pre i → ImageryDatum_post_3_2_3_2_s1 i o → L0_3_2_3_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; done)
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; omega)
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; decide)
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1]; grind)
  | (unfold ImageryDatum_pre_3_2_3_2_s1 ImageryDatum_post_3_2_3_2_s1 at *; simp_all; done)
  | (simp_all [ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1, L0_3_2_3_2_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1])

theorem trace_pre_ImageryDatum_3_4_7_s1 : ∀ i : L0_3_4_7_s1.Input, L0_3_4_7_s1.Spec.pre i → ImageryDatum_pre_3_4_7_s1 i := by
  intros
  first
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1]; done)
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1]; omega)
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1]; decide)
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1]; grind)
  | (unfold ImageryDatum_pre_3_4_7_s1 ImageryDatum_post_3_4_7_s1 at *; simp_all; done)
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1])

theorem trace_post_ImageryDatum_3_4_7_s1 : ∀ (i : L0_3_4_7_s1.Input) (o : L0_3_4_7_s1.Output), L0_3_4_7_s1.Spec.pre i → ImageryDatum_post_3_4_7_s1 i o → L0_3_4_7_s1.Spec.post i o := by
  intros
  first
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1]; done)
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1]; omega)
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1]; decide)
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1]; grind)
  | (unfold ImageryDatum_pre_3_4_7_s1 ImageryDatum_post_3_4_7_s1 at *; simp_all; done)
  | (simp_all [ImageryDatum_pre_3_4_7_s1, ImageryDatum_post_3_4_7_s1, L0_3_4_7_s1.Spec, ImageryDatum_pre_3_2_3_1_s4, ImageryDatum_post_3_2_3_1_s4, ImageryDatum_pre_3_2_3_2_s1, ImageryDatum_post_3_2_3_2_s1])

-- ===== component Message =====

def Message_pre_3_2_3_3_s2 (i : L0_3_2_3_3_s2.Input) : Prop := 
  i.imagery ≠ "" ∧
  i.date_time_group ≠ "" ∧
  i.target_location ≠ "" ∧
  i.av_position ≠ "" ∧
  i.av_heading ≠ "" ∧
  i.pos1 ≠ "" ∧
  i.pos2 ≠ ""

def Message_post_3_2_3_3_s2 (i : L0_3_2_3_3_s2.Input) (o : L0_3_2_3_3_s2.Output) : Prop := 
  (o.frozen_frame = i.imagery ∧
   o.nrt_imagery = i.imagery ∧
   o.range = 0 ∧
   o.bearing = 0) ∨
  (o.frozen_frame ≠ "" ∧
   o.nrt_imagery = i.imagery ∧
   o.range = 0 ∧
   o.bearing = 0) ∨
  (o.frozen_frame = "" ∧
   o.nrt_imagery = i.imagery ∧
   o.range = 0 ∧
   o.bearing = 0) ∨
  (o.frozen_frame = "" ∧
   o.nrt_imagery = i.imagery ∧
   o.range = 1234567890 ∧
   o.bearing = 9012345678)

def Message_pre_3_2_5_2_s1 (i : L0_3_2_5_2_s1.Input) : Prop := i.c4iMessages.Nodup
def Message_post_3_2_5_2_s1 (i : L0_3_2_5_2_s1.Input) (o : L0_3_2_5_2_s1.Output) : Prop := 
  o.processedMessages = i.c4iMessages ∧ o.preparedMessages.length = o.processedMessages.length

def Message_pre_3_2_5_s6 (i : L0_3_2_5_s6.Input) : Prop := i.files.length = 2
def Message_post_3_2_5_s6 (i : L0_3_2_5_s6.Input) (o : L0_3_2_5_s6.Output) : Prop := 
  o.compliant = true ∧
  (o.nits.length = 1 ∧ o.nits.contains "NITF201" ∧ o.nits.Nodup) ∧
  (o.imagery.length = 1 ∧ o.imagery.contains "IMAGE1" ∧ o.imagery.Nodup) ∧
  (o.video.length = 2 ∧
    o.video.contains "RS170A" ∧
    o.video.contains "RS170A_OVERLAY" ∧
    o.video.Nodup) ∧
  (o.messages.length = 1 ∧ o.messages.contains "COMM1" ∧ o.messages.Nodup)

def Message_pre_3_4_3_s1 (i : L0_3_4_3_s1.Input) : Prop := i.imagery ≠ "" ∧ i.telemetry ≠ ""
def Message_post_3_4_3_s1 (i : L0_3_4_3_s1.Input) (o : L0_3_4_3_s1.Output) : Prop := o.disseminated = true ∧
                     (i.imagery = "" → o.disseminated = false) ∧
                     (i.telemetry = "" → o.disseminated = false) ∧
                     (o.disseminated = true ↔ i.imagery ≠ "" ∧ i.telemetry ≠ "")

/-- Component Message: owns 3.2.3.3/S2, 3.2.5.2/S1, 3.2.5/S6, 3.4.3/S1. -/
def MessageContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => Message_pre_3_2_3_3_s2 i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => Message_pre_3_2_5_2_s1 i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => Message_pre_3_2_5_s6 i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => Message_pre_3_4_3_s1 i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_2_3_3_s2 i => ∃ o, m' = .res_3_2_3_3_s2 o ∧ Message_post_3_2_3_3_s2 i o
    | .req_3_2_5_2_s1 i => ∃ o, m' = .res_3_2_5_2_s1 o ∧ Message_post_3_2_5_2_s1 i o
    | .req_3_2_5_s6 i => ∃ o, m' = .res_3_2_5_s6 o ∧ Message_post_3_2_5_s6 i o
    | .req_3_4_3_s1 i => ∃ o, m' = .res_3_4_3_s1 o ∧ Message_post_3_4_3_s1 i o
    | _ => m' = m

theorem trace_pre_Message_3_2_3_3_s2 : ∀ i : L0_3_2_3_3_s2.Input, L0_3_2_3_3_s2.Spec.pre i → Message_pre_3_2_3_3_s2 i := by
  intros
  first
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; done)
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; omega)
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; decide)
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; grind)
  | (unfold Message_pre_3_2_3_3_s2 Message_post_3_2_3_3_s2 at *; simp_all; done)
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1])

theorem trace_post_Message_3_2_3_3_s2 : ∀ (i : L0_3_2_3_3_s2.Input) (o : L0_3_2_3_3_s2.Output), L0_3_2_3_3_s2.Spec.pre i → Message_post_3_2_3_3_s2 i o → L0_3_2_3_3_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; done)
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; omega)
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; decide)
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; grind)
  | (unfold Message_pre_3_2_3_3_s2 Message_post_3_2_3_3_s2 at *; simp_all; done)
  | (simp_all [Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, L0_3_2_3_3_s2.Spec, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1])

theorem trace_pre_Message_3_2_5_2_s1 : ∀ i : L0_3_2_5_2_s1.Input, L0_3_2_5_2_s1.Spec.pre i → Message_pre_3_2_5_2_s1 i := by
  intros
  first
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; done)
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; omega)
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; decide)
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; grind)
  | (unfold Message_pre_3_2_5_2_s1 Message_post_3_2_5_2_s1 at *; simp_all; done)
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1])

theorem trace_post_Message_3_2_5_2_s1 : ∀ (i : L0_3_2_5_2_s1.Input) (o : L0_3_2_5_2_s1.Output), L0_3_2_5_2_s1.Spec.pre i → Message_post_3_2_5_2_s1 i o → L0_3_2_5_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; done)
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; omega)
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; decide)
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; grind)
  | (unfold Message_pre_3_2_5_2_s1 Message_post_3_2_5_2_s1 at *; simp_all; done)
  | (simp_all [Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, L0_3_2_5_2_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_s6, Message_post_3_2_5_s6, Message_pre_3_4_3_s1, Message_post_3_4_3_s1])

theorem trace_pre_Message_3_2_5_s6 : ∀ i : L0_3_2_5_s6.Input, L0_3_2_5_s6.Spec.pre i → Message_pre_3_2_5_s6 i := by
  intros
  first
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; done)
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; omega)
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; decide)
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; grind)
  | (unfold Message_pre_3_2_5_s6 Message_post_3_2_5_s6 at *; simp_all; done)
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1])

theorem trace_post_Message_3_2_5_s6 : ∀ (i : L0_3_2_5_s6.Input) (o : L0_3_2_5_s6.Output), L0_3_2_5_s6.Spec.pre i → Message_post_3_2_5_s6 i o → L0_3_2_5_s6.Spec.post i o := by
  intros
  first
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; done)
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; omega)
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; decide)
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1]; grind)
  | (unfold Message_pre_3_2_5_s6 Message_post_3_2_5_s6 at *; simp_all; done)
  | (simp_all [Message_pre_3_2_5_s6, Message_post_3_2_5_s6, L0_3_2_5_s6.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_4_3_s1, Message_post_3_4_3_s1])

theorem trace_pre_Message_3_4_3_s1 : ∀ i : L0_3_4_3_s1.Input, L0_3_4_3_s1.Spec.pre i → Message_pre_3_4_3_s1 i := by
  intros
  first
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6]; done)
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6]; omega)
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6]; decide)
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6]; grind)
  | (unfold Message_pre_3_4_3_s1 Message_post_3_4_3_s1 at *; simp_all; done)
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6])

theorem trace_post_Message_3_4_3_s1 : ∀ (i : L0_3_4_3_s1.Input) (o : L0_3_4_3_s1.Output), L0_3_4_3_s1.Spec.pre i → Message_post_3_4_3_s1 i o → L0_3_4_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6]; done)
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6]; omega)
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6]; decide)
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6]; grind)
  | (unfold Message_pre_3_4_3_s1 Message_post_3_4_3_s1 at *; simp_all; done)
  | (simp_all [Message_pre_3_4_3_s1, Message_post_3_4_3_s1, L0_3_4_3_s1.Spec, Message_pre_3_2_3_3_s2, Message_post_3_2_3_3_s2, Message_pre_3_2_5_2_s1, Message_post_3_2_5_2_s1, Message_pre_3_2_5_s6, Message_post_3_2_5_s6])

-- ===== component Datum3 =====

def Datum3_pre_3_2_3_1_s1 (i : L0_3_2_3_1_s1.Input) : Prop := 
  i.video ≠ "" ∧ i.freezeFrame ≠ "" ∧ i.isSAR

def Datum3_post_3_2_3_1_s1 (i : L0_3_2_3_1_s1.Input) (o : L0_3_2_3_1_s1.Output) : Prop := 
  if i.isSAR then
    o.formatted = i.video ∧
    o.stored = i.video ∧
    o.routed = i.video ∧
    o.recorded = i.video ∧
    o.freezeFrameStored = i.freezeFrame ∧
    o.videoRetrieved = i.video ∧
    o.videoDisplayed = i.video ∧
    o.freezeFramePrinted = i.freezeFrame ∧
    o.imageryProcessed = i.video
  else
    o.formatted = i.video ∧
    o.stored = i.video ∧
    o.routed = i.video ∧
    o.recorded = i.video ∧
    o.freezeFrameStored = i.freezeFrame ∧
    o.videoRetrieved = i.video ∧
    o.videoDisplayed = i.video ∧
    o.freezeFramePrinted = i.freezeFrame ∧
    o.imageryProcessed = i.video

def Datum3_pre_3_2_5_2_s2 (i : L0_3_2_5_2_s2.Input) : Prop := i.format ≠ ""
def Datum3_post_3_2_5_2_s2 (i : L0_3_2_5_2_s2.Input) (o : L0_3_2_5_2_s2.Output) : Prop := 
  o.formatted = i.format ∧
  o.stored = true ∧
  o.routed = true ∧
  o.displayed = true ∧
  (o.formatted = i.format ↔ true) ∧
  (o.stored = true ↔ true) ∧
  (o.routed = true ↔ true) ∧
  (o.displayed = true ↔ true)

def Datum3_pre_3_2_5_s5 (i : L0_3_2_5_s5.Input) : Prop := 
  i.dataServer ≠ "" ∧ i.videoCables.Nodup ∧ i.radios.Nodup

def Datum3_post_3_2_5_s5 (i : L0_3_2_5_s5.Input) (o : L0_3_2_5_s5.Output) : Prop := 
  (o.receivedData = true ↔
    i.dataServer ≠ "" ∧
    (∃ v ∈ i.videoCables, o.liveVideo = true) ∧
    (∃ r ∈ i.radios, o.interfacedRadios = true)) ∧
  (o.liveVideo = true ↔
    ∃ v ∈ i.videoCables, o.liveVideo = true) ∧
  (o.interfacedRadios = true ↔
    ∃ r ∈ i.radios, o.interfacedRadios = true)

/-- Component Datum3: owns 3.2.3.1/S1, 3.2.5.2/S2, 3.2.5/S5. -/
def Datum3Contract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => Datum3_pre_3_2_3_1_s1 i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => Datum3_pre_3_2_5_2_s2 i
    | .req_3_2_5_s5 i => Datum3_pre_3_2_5_s5 i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_2_3_1_s1 i => ∃ o, m' = .res_3_2_3_1_s1 o ∧ Datum3_post_3_2_3_1_s1 i o
    | .req_3_2_5_2_s2 i => ∃ o, m' = .res_3_2_5_2_s2 o ∧ Datum3_post_3_2_5_2_s2 i o
    | .req_3_2_5_s5 i => ∃ o, m' = .res_3_2_5_s5 o ∧ Datum3_post_3_2_5_s5 i o
    | _ => m' = m

theorem trace_pre_Datum3_3_2_3_1_s1 : ∀ i : L0_3_2_3_1_s1.Input, L0_3_2_3_1_s1.Spec.pre i → Datum3_pre_3_2_3_1_s1 i := by
  intros
  first
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; done)
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; omega)
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; decide)
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; grind)
  | (unfold Datum3_pre_3_2_3_1_s1 Datum3_post_3_2_3_1_s1 at *; simp_all; done)
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5])

theorem trace_post_Datum3_3_2_3_1_s1 : ∀ (i : L0_3_2_3_1_s1.Input) (o : L0_3_2_3_1_s1.Output), L0_3_2_3_1_s1.Spec.pre i → Datum3_post_3_2_3_1_s1 i o → L0_3_2_3_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; done)
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; omega)
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; decide)
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; grind)
  | (unfold Datum3_pre_3_2_3_1_s1 Datum3_post_3_2_3_1_s1 at *; simp_all; done)
  | (simp_all [Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5])

theorem trace_pre_Datum3_3_2_5_2_s2 : ∀ i : L0_3_2_5_2_s2.Input, L0_3_2_5_2_s2.Spec.pre i → Datum3_pre_3_2_5_2_s2 i := by
  intros
  first
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; done)
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; omega)
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; decide)
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; grind)
  | (unfold Datum3_pre_3_2_5_2_s2 Datum3_post_3_2_5_2_s2 at *; simp_all; done)
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5])

theorem trace_post_Datum3_3_2_5_2_s2 : ∀ (i : L0_3_2_5_2_s2.Input) (o : L0_3_2_5_2_s2.Output), L0_3_2_5_2_s2.Spec.pre i → Datum3_post_3_2_5_2_s2 i o → L0_3_2_5_2_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; done)
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; omega)
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; decide)
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5]; grind)
  | (unfold Datum3_pre_3_2_5_2_s2 Datum3_post_3_2_5_2_s2 at *; simp_all; done)
  | (simp_all [Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2, L0_3_2_5_2_s2.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5])

theorem trace_pre_Datum3_3_2_5_s5 : ∀ i : L0_3_2_5_s5.Input, L0_3_2_5_s5.Spec.pre i → Datum3_pre_3_2_5_s5 i := by
  intros
  first
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2]; done)
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2]; omega)
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2]; decide)
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2]; grind)
  | (unfold Datum3_pre_3_2_5_s5 Datum3_post_3_2_5_s5 at *; simp_all; done)
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2])

theorem trace_post_Datum3_3_2_5_s5 : ∀ (i : L0_3_2_5_s5.Input) (o : L0_3_2_5_s5.Output), L0_3_2_5_s5.Spec.pre i → Datum3_post_3_2_5_s5 i o → L0_3_2_5_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2]; done)
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2]; omega)
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2]; decide)
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2]; grind)
  | (unfold Datum3_pre_3_2_5_s5 Datum3_post_3_2_5_s5 at *; simp_all; done)
  | (simp_all [Datum3_pre_3_2_5_s5, Datum3_post_3_2_5_s5, L0_3_2_5_s5.Spec, Datum3_pre_3_2_3_1_s1, Datum3_post_3_2_3_1_s1, Datum3_pre_3_2_5_2_s2, Datum3_post_3_2_5_2_s2])

-- ===== component Override =====

def Override_pre_3_2_2_1_1_1_s1 (i : L0_3_2_2_1_1_1_s1.Input) : Prop := i.controlCommands.length > 0
def Override_post_3_2_2_1_1_1_s1 (i : L0_3_2_2_1_1_1_s1.Input) (o : L0_3_2_2_1_1_1_s1.Output) : Prop := 
  o.flightBehavior = i.flightBehavior ∧
  o.manualOverride = i.manualOverride ∧
  (i.manualOverride → o.flightBehavior = "manual") ∧
  (¬i.manualOverride → o.flightBehavior = i.flightBehavior) ∧
  (∀ c ∈ i.controlCommands, o.flightBehavior = "manual" →
   (c = "override" ↔ o.manualOverride = true))

def Override_pre_3_2_2_2_1_s1 (i : L0_3_2_2_2_1_s1.Input) : Prop := i.override = true
def Override_post_3_2_2_2_1_s1 (i : L0_3_2_2_2_1_s1.Input) (o : L0_3_2_2_2_1_s1.Output) : Prop := o.payloadControl ∈ i.payloadMethods ∧ (o.payloadControl = "override" ↔ i.override = true)

/-- Component Override: owns 3.2.2.1.1.1/S1, 3.2.2.2.1/S1. -/
def OverrideContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => Override_pre_3_2_2_1_1_1_s1 i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => Override_pre_3_2_2_2_1_s1 i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_2_2_1_1_1_s1 i => ∃ o, m' = .res_3_2_2_1_1_1_s1 o ∧ Override_post_3_2_2_1_1_1_s1 i o
    | .req_3_2_2_2_1_s1 i => ∃ o, m' = .res_3_2_2_2_1_s1 o ∧ Override_post_3_2_2_2_1_s1 i o
    | _ => m' = m

theorem trace_pre_Override_3_2_2_1_1_1_s1 : ∀ i : L0_3_2_2_1_1_1_s1.Input, L0_3_2_2_1_1_1_s1.Spec.pre i → Override_pre_3_2_2_1_1_1_s1 i := by
  intros
  first
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1]; done)
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1]; omega)
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1]; decide)
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1]; grind)
  | (unfold Override_pre_3_2_2_1_1_1_s1 Override_post_3_2_2_1_1_1_s1 at *; simp_all; done)
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1])

theorem trace_post_Override_3_2_2_1_1_1_s1 : ∀ (i : L0_3_2_2_1_1_1_s1.Input) (o : L0_3_2_2_1_1_1_s1.Output), L0_3_2_2_1_1_1_s1.Spec.pre i → Override_post_3_2_2_1_1_1_s1 i o → L0_3_2_2_1_1_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1]; done)
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1]; omega)
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1]; decide)
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1]; grind)
  | (unfold Override_pre_3_2_2_1_1_1_s1 Override_post_3_2_2_1_1_1_s1 at *; simp_all; done)
  | (simp_all [Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1, L0_3_2_2_1_1_1_s1.Spec, Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1])

theorem trace_pre_Override_3_2_2_2_1_s1 : ∀ i : L0_3_2_2_2_1_s1.Input, L0_3_2_2_2_1_s1.Spec.pre i → Override_pre_3_2_2_2_1_s1 i := by
  intros
  first
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1]; done)
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1]; omega)
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1]; decide)
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1]; grind)
  | (unfold Override_pre_3_2_2_2_1_s1 Override_post_3_2_2_2_1_s1 at *; simp_all; done)
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1])

theorem trace_post_Override_3_2_2_2_1_s1 : ∀ (i : L0_3_2_2_2_1_s1.Input) (o : L0_3_2_2_2_1_s1.Output), L0_3_2_2_2_1_s1.Spec.pre i → Override_post_3_2_2_2_1_s1 i o → L0_3_2_2_2_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1]; done)
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1]; omega)
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1]; decide)
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1]; grind)
  | (unfold Override_pre_3_2_2_2_1_s1 Override_post_3_2_2_2_1_s1 at *; simp_all; done)
  | (simp_all [Override_pre_3_2_2_2_1_s1, Override_post_3_2_2_2_1_s1, L0_3_2_2_2_1_s1.Spec, Override_pre_3_2_2_1_1_1_s1, Override_post_3_2_2_1_1_1_s1])

-- ===== component Payload =====

def Payload_pre_3_2_1_s5 (i : L0_3_2_1_s5.Input) : Prop := i.missionPlanParams ≠ "" ∧ i.avType ≠ "" ∧ i.avId ≠ "" ∧ i.payloadType ≠ "" ∧ i.gcaInfo ≠ "" ∧ i.commPreSet ≠ "" ∧ i.flightRoutePlan ≠ "" ∧ i.payloadPlan ≠ ""
def Payload_post_3_2_1_s5 (i : L0_3_2_1_s5.Input) (o : L0_3_2_1_s5.Output) : Prop := o.missionPlanParams = i.missionPlanParams ∧ o.avType = i.avType ∧ o.avId = i.avId ∧ o.payloadType = i.payloadType ∧ o.gcaInfo = i.gcaInfo ∧ o.commPreSet = i.commPreSet ∧ o.flightRoutePlan = i.flightRoutePlan ∧ o.payloadPlan = i.payloadPlan ∧ o.saved = true

def Payload_pre_3_2_2_1_s1 (i : L0_3_2_2_1_s1.Input) : Prop := i.isInteroperable = true
def Payload_post_3_2_2_1_s1 (i : L0_3_2_2_1_s1.Input) (o : L0_3_2_2_1_s1.Output) : Prop := 
  (o.avType = i.avType) ∧
  (o.isInteroperable = i.isInteroperable) ∧
  (o.notifyLimit = i.notifyLimit) ∧
  (o.passControlTo.getD "" = i.passControlTo.getD "") ∧
  (o.receiveControlFrom.getD "" = i.receiveControlFrom.getD "") ∧
  (o.controlPassed = (o.passControlTo.isSome ∧ o.passControlTo.getD "" ≠ i.receiveControlFrom.getD "")) ∧
  (o.controlReceived = (o.receiveControlFrom.isSome ∧ o.receiveControlFrom.getD "" ≠ i.passControlTo.getD ""))

def Payload_pre_3_2_2_s2 (i : L0_3_2_2_s2.Input) : Prop := i.av1Selected ∨ i.av2Selected
def Payload_post_3_2_2_s2 (i : L0_3_2_2_s2.Input) (o : L0_3_2_2_s2.Output) : Prop := 
  (o.av1Control = true ↔ i.av1Selected) ∧
  (o.av2Control = true ↔ i.av2Selected) ∧
  (o.telemetryReceived = true ↔ i.telemetry.Nodup) ∧
  (o.payloadReceived = true ↔ i.payload.Nodup)

-- harness fallback for 3.14/S6 (trace `post` not proved): its contract is its L0 spec
def Payload_pre_3_14_s6 (i : L0_3_14_s6.Input) : Prop := L0_3_14_s6.Spec.pre i
def Payload_post_3_14_s6 (i : L0_3_14_s6.Input) (o : L0_3_14_s6.Output) : Prop := L0_3_14_s6.Spec.post i o

/-- Component Payload: owns 3.14/S6, 3.2.1/S5, 3.2.2.1/S1, 3.2.2/S2. -/
def PayloadContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => Payload_pre_3_14_s6 i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => Payload_pre_3_2_1_s5 i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => Payload_pre_3_2_2_1_s1 i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => Payload_pre_3_2_2_s2 i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_14_s6 i => ∃ o, m' = .res_3_14_s6 o ∧ Payload_post_3_14_s6 i o
    | .req_3_2_1_s5 i => ∃ o, m' = .res_3_2_1_s5 o ∧ Payload_post_3_2_1_s5 i o
    | .req_3_2_2_1_s1 i => ∃ o, m' = .res_3_2_2_1_s1 o ∧ Payload_post_3_2_2_1_s1 i o
    | .req_3_2_2_s2 i => ∃ o, m' = .res_3_2_2_s2 o ∧ Payload_post_3_2_2_s2 i o
    | _ => m' = m

theorem trace_pre_Payload_3_14_s6 : ∀ i : L0_3_14_s6.Input, L0_3_14_s6.Spec.pre i → Payload_pre_3_14_s6 i := by
  intro i h
  exact h

theorem trace_post_Payload_3_14_s6 : ∀ (i : L0_3_14_s6.Input) (o : L0_3_14_s6.Output), L0_3_14_s6.Spec.pre i → Payload_post_3_14_s6 i o → L0_3_14_s6.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Payload_3_2_1_s5 : ∀ i : L0_3_2_1_s5.Input, L0_3_2_1_s5.Spec.pre i → Payload_pre_3_2_1_s5 i := by
  intros
  first
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; done)
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; omega)
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; decide)
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; grind)
  | (unfold Payload_pre_3_2_1_s5 Payload_post_3_2_1_s5 at *; simp_all; done)
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6])

theorem trace_post_Payload_3_2_1_s5 : ∀ (i : L0_3_2_1_s5.Input) (o : L0_3_2_1_s5.Output), L0_3_2_1_s5.Spec.pre i → Payload_post_3_2_1_s5 i o → L0_3_2_1_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; done)
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; omega)
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; decide)
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; grind)
  | (unfold Payload_pre_3_2_1_s5 Payload_post_3_2_1_s5 at *; simp_all; done)
  | (simp_all [Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, L0_3_2_1_s5.Spec, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6])

theorem trace_pre_Payload_3_2_2_1_s1 : ∀ i : L0_3_2_2_1_s1.Input, L0_3_2_2_1_s1.Spec.pre i → Payload_pre_3_2_2_1_s1 i := by
  intros
  first
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; done)
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; omega)
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; decide)
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; grind)
  | (unfold Payload_pre_3_2_2_1_s1 Payload_post_3_2_2_1_s1 at *; simp_all; done)
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6])

theorem trace_post_Payload_3_2_2_1_s1 : ∀ (i : L0_3_2_2_1_s1.Input) (o : L0_3_2_2_1_s1.Output), L0_3_2_2_1_s1.Spec.pre i → Payload_post_3_2_2_1_s1 i o → L0_3_2_2_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; done)
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; omega)
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; decide)
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6]; grind)
  | (unfold Payload_pre_3_2_2_1_s1 Payload_post_3_2_2_1_s1 at *; simp_all; done)
  | (simp_all [Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, L0_3_2_2_1_s1.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, Payload_pre_3_14_s6, Payload_post_3_14_s6])

theorem trace_pre_Payload_3_2_2_s2 : ∀ i : L0_3_2_2_s2.Input, L0_3_2_2_s2.Spec.pre i → Payload_pre_3_2_2_s2 i := by
  intros
  first
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6]; done)
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6]; omega)
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6]; decide)
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6]; grind)
  | (unfold Payload_pre_3_2_2_s2 Payload_post_3_2_2_s2 at *; simp_all; done)
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6])

theorem trace_post_Payload_3_2_2_s2 : ∀ (i : L0_3_2_2_s2.Input) (o : L0_3_2_2_s2.Output), L0_3_2_2_s2.Spec.pre i → Payload_post_3_2_2_s2 i o → L0_3_2_2_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6]; done)
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6]; omega)
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6]; decide)
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6]; grind)
  | (unfold Payload_pre_3_2_2_s2 Payload_post_3_2_2_s2 at *; simp_all; done)
  | (simp_all [Payload_pre_3_2_2_s2, Payload_post_3_2_2_s2, L0_3_2_2_s2.Spec, Payload_pre_3_2_1_s5, Payload_post_3_2_1_s5, Payload_pre_3_2_2_1_s1, Payload_post_3_2_2_1_s1, Payload_pre_3_14_s6, Payload_post_3_14_s6])

-- ===== component TrainComplete =====

def TrainComplete_pre_3_14_s3 (i : L0_3_14_s3.Input) : Prop := i.personnelType ∈ ["civilian", "active duty", "reserve military"] ∧ i.trainingType ∈ ["individual", "crew", "new equipment", "initial", "formal", "on-the-job"]
def TrainComplete_post_3_14_s3 (i : L0_3_14_s3.Input) (o : L0_3_14_s3.Output) : Prop := (o.trainingComplete = true ↔ (i.personnelType = "civilian" ∧ (i.trainingType = "individual" ∨ i.trainingType = "new equipment" ∨ i.trainingType = "initial" ∨ i.trainingType = "formal" ∨ i.trainingType = "on-the-job")) ∨ (i.personnelType = "active duty" ∧ (i.trainingType = "individual" ∨ i.trainingType = "new equipment" ∨ i.trainingType = "initial" ∨ i.trainingType = "formal" ∨ i.trainingType = "on-the-job")) ∨ (i.personnelType = "reserve military" ∧ (i.trainingType = "individual" ∨ i.trainingType = "crew" ∨ i.trainingType = "new equipment" ∨ i.trainingType = "initial" ∨ i.trainingType = "formal" ∨ i.trainingType = "on-the-job"))) ∧ (o.trainingComplete = false ↔ (i.personnelType = "active duty" ∧ i.trainingType = "crew"))

-- harness fallback for 3.8.4/S1 (no valid contract from the model): its contract is its L0 spec
def TrainComplete_pre_3_8_4_s1 (i : L0_3_8_4_s1.Input) : Prop := L0_3_8_4_s1.Spec.pre i
def TrainComplete_post_3_8_4_s1 (i : L0_3_8_4_s1.Input) (o : L0_3_8_4_s1.Output) : Prop := L0_3_8_4_s1.Spec.post i o

/-- Component TrainComplete: owns 3.14/S3, 3.8.4/S1. -/
def TrainCompleteContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => TrainComplete_pre_3_14_s3 i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => L0_3_2_1_1_1_s2.Spec.pre i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => TrainComplete_pre_3_8_4_s1 i
    | _ => True
  post := fun m m' => match m with
    | .req_3_14_s3 i => ∃ o, m' = .res_3_14_s3 o ∧ TrainComplete_post_3_14_s3 i o
    | .req_3_8_4_s1 i => ∃ o, m' = .res_3_8_4_s1 o ∧ TrainComplete_post_3_8_4_s1 i o
    | _ => m' = m

theorem trace_pre_TrainComplete_3_14_s3 : ∀ i : L0_3_14_s3.Input, L0_3_14_s3.Spec.pre i → TrainComplete_pre_3_14_s3 i := by
  intros
  first
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1]; done)
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1]; omega)
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1]; decide)
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1]; grind)
  | (unfold TrainComplete_pre_3_14_s3 TrainComplete_post_3_14_s3 at *; simp_all; done)
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1])

theorem trace_post_TrainComplete_3_14_s3 : ∀ (i : L0_3_14_s3.Input) (o : L0_3_14_s3.Output), L0_3_14_s3.Spec.pre i → TrainComplete_post_3_14_s3 i o → L0_3_14_s3.Spec.post i o := by
  intros
  first
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1]; done)
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1]; omega)
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1]; decide)
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1]; grind)
  | (unfold TrainComplete_pre_3_14_s3 TrainComplete_post_3_14_s3 at *; simp_all; done)
  | (simp_all [TrainComplete_pre_3_14_s3, TrainComplete_post_3_14_s3, L0_3_14_s3.Spec, TrainComplete_pre_3_8_4_s1, TrainComplete_post_3_8_4_s1])

theorem trace_pre_TrainComplete_3_8_4_s1 : ∀ i : L0_3_8_4_s1.Input, L0_3_8_4_s1.Spec.pre i → TrainComplete_pre_3_8_4_s1 i := by
  intro i h
  exact h

theorem trace_post_TrainComplete_3_8_4_s1 : ∀ (i : L0_3_8_4_s1.Input) (o : L0_3_8_4_s1.Output), L0_3_8_4_s1.Spec.pre i → TrainComplete_post_3_8_4_s1 i o → L0_3_8_4_s1.Spec.post i o := by
  intro i o _ h
  exact h

-- ===== component Waypoint =====

def Waypoint_pre_3_2_1_1_1_s2 (i : L0_3_2_1_1_1_s2.Input) : Prop := i.threats.Nodup ∧ i.icons.Nodup
def Waypoint_post_3_2_1_1_1_s2 (i : L0_3_2_1_1_1_s2.Input) (o : L0_3_2_1_1_1_s2.Output) : Prop := 
  (o.threats = i.threats.filter (fun t => t ∈ i.threats.take i.maxThreats)) ∧
  (o.waypoints = i.waypoints) ∧
  (o.mapData = i.mapData) ∧
  (o.zoomLevel = i.zoomLevel) ∧
  (o.scrollPos = i.scrollPos) ∧
  (o.mapScale = i.mapScale) ∧
  (o.icons = i.icons)

/-- Component Waypoint: owns 3.2.1.1.1/S2. -/
def WaypointContract : Contract DatumSysMsg DatumSysMsg where
  pre := fun m => match m with
    | .req_3_1_1_2_s1 i => L0_3_1_1_2_s1.Spec.pre i
    | .req_3_10_1_s1 i => L0_3_10_1_s1.Spec.pre i
    | .req_3_10_3_s1 i => L0_3_10_3_s1.Spec.pre i
    | .req_3_12_6_s1 i => L0_3_12_6_s1.Spec.pre i
    | .req_3_12_7_s1 i => L0_3_12_7_s1.Spec.pre i
    | .req_3_13_1_s4 i => L0_3_13_1_s4.Spec.pre i
    | .req_3_14_s3 i => L0_3_14_s3.Spec.pre i
    | .req_3_14_s5 i => L0_3_14_s5.Spec.pre i
    | .req_3_14_s6 i => L0_3_14_s6.Spec.pre i
    | .req_3_15_1_5_s1 i => L0_3_15_1_5_s1.Spec.pre i
    | .req_3_2_1_1_1_s2 i => Waypoint_pre_3_2_1_1_1_s2 i
    | .req_3_2_1_s5 i => L0_3_2_1_s5.Spec.pre i
    | .req_3_2_1_s6 i => L0_3_2_1_s6.Spec.pre i
    | .req_3_2_11_s1 i => L0_3_2_11_s1.Spec.pre i
    | .req_3_2_2_1_1_1_s1 i => L0_3_2_2_1_1_1_s1.Spec.pre i
    | .req_3_2_2_1_1_s1 i => L0_3_2_2_1_1_s1.Spec.pre i
    | .req_3_2_2_1_2_s1 i => L0_3_2_2_1_2_s1.Spec.pre i
    | .req_3_2_2_1_3_s1 i => L0_3_2_2_1_3_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s1 i => L0_3_2_2_1_5_1_s1.Spec.pre i
    | .req_3_2_2_1_5_1_s2 i => L0_3_2_2_1_5_1_s2.Spec.pre i
    | .req_3_2_2_1_s1 i => L0_3_2_2_1_s1.Spec.pre i
    | .req_3_2_2_1_s2 i => L0_3_2_2_1_s2.Spec.pre i
    | .req_3_2_2_2_1_s1 i => L0_3_2_2_2_1_s1.Spec.pre i
    | .req_3_2_2_2_s1 i => L0_3_2_2_2_s1.Spec.pre i
    | .req_3_2_2_3_1_s1 i => L0_3_2_2_3_1_s1.Spec.pre i
    | .req_3_2_2_s2 i => L0_3_2_2_s2.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_3_1_s3 i => L0_3_2_3_1_s3.Spec.pre i
    | .req_3_2_3_1_s4 i => L0_3_2_3_1_s4.Spec.pre i
    | .req_3_2_3_2_s1 i => L0_3_2_3_2_s1.Spec.pre i
    | .req_3_2_3_3_s1 i => L0_3_2_3_3_s1.Spec.pre i
    | .req_3_2_3_3_s2 i => L0_3_2_3_3_s2.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_5_2_s1 i => L0_3_2_5_2_s1.Spec.pre i
    | .req_3_2_5_2_s2 i => L0_3_2_5_2_s2.Spec.pre i
    | .req_3_2_5_s5 i => L0_3_2_5_s5.Spec.pre i
    | .req_3_2_5_s6 i => L0_3_2_5_s6.Spec.pre i
    | .req_3_3_1_4_s2 i => L0_3_3_1_4_s2.Spec.pre i
    | .req_3_3_1_6_s2 i => L0_3_3_1_6_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_7_s1 i => L0_3_4_7_s1.Spec.pre i
    | .req_3_8_4_s1 i => L0_3_8_4_s1.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_2_1_1_1_s2 i => ∃ o, m' = .res_3_2_1_1_1_s2 o ∧ Waypoint_post_3_2_1_1_1_s2 i o
    | _ => m' = m

theorem trace_pre_Waypoint_3_2_1_1_1_s2 : ∀ i : L0_3_2_1_1_1_s2.Input, L0_3_2_1_1_1_s2.Spec.pre i → Waypoint_pre_3_2_1_1_1_s2 i := by
  intros
  first
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec]; done)
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec]; omega)
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec]; decide)
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec]; grind)
  | (unfold Waypoint_pre_3_2_1_1_1_s2 Waypoint_post_3_2_1_1_1_s2 at *; simp_all; done)
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec])

theorem trace_post_Waypoint_3_2_1_1_1_s2 : ∀ (i : L0_3_2_1_1_1_s2.Input) (o : L0_3_2_1_1_1_s2.Output), L0_3_2_1_1_1_s2.Spec.pre i → Waypoint_post_3_2_1_1_1_s2 i o → L0_3_2_1_1_1_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec]; done)
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec]; omega)
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec]; decide)
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec]; grind)
  | (unfold Waypoint_pre_3_2_1_1_1_s2 Waypoint_post_3_2_1_1_1_s2 at *; simp_all; done)
  | (simp_all [Waypoint_pre_3_2_1_1_1_s2, Waypoint_post_3_2_1_1_1_s2, L0_3_2_1_1_1_s2.Spec])

theorem po1_ElapseMicro_Mode : Contract.Compatible ElapseMicroContract ModeContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => cases hpost; exact hpre
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => cases hpost; exact hpre
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => cases hpost; exact trace_pre_Mode_3_13_1_s4 i hpre
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => cases hpost; exact hpre
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => cases hpost; exact trace_pre_Mode_3_14_s5 i hpre
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => cases hpost; exact hpre
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => cases hpost; exact trace_pre_Mode_3_15_1_5_s1 i hpre
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => cases hpost; exact hpre
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => cases hpost; exact hpre
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => cases hpost; exact hpre
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => cases hpost; exact trace_pre_Mode_3_2_2_1_1_s1 i hpre
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => cases hpost; exact trace_pre_Mode_3_2_2_1_2_s1 i hpre
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => cases hpost; exact trace_pre_Mode_3_2_2_1_3_s1 i hpre
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => cases hpost; exact trace_pre_Mode_3_2_2_1_5_1_s2 i hpre
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => cases hpost; exact trace_pre_Mode_3_2_2_3_1_s1 i hpre
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => cases hpost; exact hpre
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => cases hpost; exact hpre
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => cases hpost; exact hpre
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => cases hpost; exact hpre
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => cases hpost; exact hpre
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => cases hpost; exact hpre
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => cases hpost; exact hpre
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => cases hpost; exact hpre
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => cases hpost; exact hpre
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po1_Mode_Datum : Contract.Compatible ModeContract DatumContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => cases hpost; exact trace_pre_Datum_3_10_1_s1 i hpre
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => cases hpost; exact hpre
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => cases hpost; exact hpre
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => cases hpost; exact hpre
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => cases hpost; exact hpre
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => cases hpost; exact hpre
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => cases hpost; exact hpre
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => cases hpost; exact trace_pre_Datum_3_2_1_s6 i hpre
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => cases hpost; exact hpre
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => cases hpost; exact trace_pre_Datum_3_2_2_1_5_1_s1 i hpre
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => cases hpost; exact trace_pre_Datum_3_2_2_2_s1 i hpre
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => cases hpost; exact hpre
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => cases hpost; exact hpre
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => cases hpost; exact hpre
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => cases hpost; exact hpre
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact trace_pre_Datum_3_2_3_s1 i hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => cases hpost; exact hpre
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => cases hpost; exact hpre
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => cases hpost; exact hpre
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => cases hpost; exact hpre
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => cases hpost; exact hpre
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => cases hpost; exact hpre
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po1_Datum_Datum2 : Contract.Compatible DatumContract Datum2Contract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => cases hpost; exact trace_pre_Datum2_3_10_3_s1 i hpre
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => cases hpost; exact hpre
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => cases hpost; exact hpre
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => cases hpost; exact hpre
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => cases hpost; exact hpre
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => cases hpost; exact hpre
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => cases hpost; exact hpre
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => cases hpost; exact hpre
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => cases hpost; exact hpre
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => cases hpost; exact trace_pre_Datum2_3_2_11_s1 i hpre
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => cases hpost; exact trace_pre_Datum2_3_2_2_1_s2 i hpre
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => cases hpost; exact hpre
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => cases hpost; exact hpre
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => cases hpost; exact hpre
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => cases hpost; exact hpre
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => cases hpost; exact trace_pre_Datum2_3_2_3_3_s1 i hpre
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => cases hpost; exact hpre
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => cases hpost; exact hpre
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => cases hpost; exact hpre
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => cases hpost; exact trace_pre_Datum2_3_3_1_4_s2 i hpre
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => cases hpost; exact trace_pre_Datum2_3_3_1_6_s2 i hpre
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => cases hpost; exact hpre
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po1_Datum2_ImageryDatum : Contract.Compatible Datum2Contract ImageryDatumContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => cases hpost; exact hpre
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => cases hpost; exact hpre
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => cases hpost; exact hpre
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => cases hpost; exact hpre
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => cases hpost; exact hpre
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => cases hpost; exact hpre
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => cases hpost; exact hpre
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => cases hpost; exact hpre
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => cases hpost; exact hpre
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => cases hpost; exact hpre
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => cases hpost; exact hpre
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => cases hpost; exact hpre
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => cases hpost; exact trace_pre_ImageryDatum_3_2_3_1_s4 i hpre
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => cases hpost; exact trace_pre_ImageryDatum_3_2_3_2_s1 i hpre
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => cases hpost; exact hpre
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => cases hpost; exact hpre
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => cases hpost; exact hpre
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => cases hpost; exact trace_pre_ImageryDatum_3_4_7_s1 i hpre
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po1_ImageryDatum_Message : Contract.Compatible ImageryDatumContract MessageContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => cases hpost; exact hpre
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => cases hpost; exact hpre
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => cases hpost; exact hpre
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => cases hpost; exact hpre
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => cases hpost; exact hpre
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => cases hpost; exact hpre
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => cases hpost; exact hpre
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => cases hpost; exact hpre
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => cases hpost; exact hpre
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => cases hpost; exact hpre
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => cases hpost; exact hpre
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => cases hpost; exact hpre
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => cases hpost; exact hpre
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => cases hpost; exact hpre
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => cases hpost; exact trace_pre_Message_3_2_3_3_s2 i hpre
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => cases hpost; exact trace_pre_Message_3_2_5_2_s1 i hpre
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => cases hpost; exact hpre
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => cases hpost; exact hpre
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact trace_pre_Message_3_2_5_s6 i hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => cases hpost; exact hpre
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => cases hpost; exact hpre
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact trace_pre_Message_3_4_3_s1 i hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po1_Message_Datum3 : Contract.Compatible MessageContract Datum3Contract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => cases hpost; exact hpre
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => cases hpost; exact hpre
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => cases hpost; exact hpre
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => cases hpost; exact hpre
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => cases hpost; exact hpre
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => cases hpost; exact hpre
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => cases hpost; exact hpre
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => cases hpost; exact hpre
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => cases hpost; exact hpre
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => cases hpost; exact hpre
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => cases hpost; exact hpre
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => cases hpost; exact hpre
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => cases hpost; exact hpre
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact trace_pre_Datum3_3_2_3_1_s1 i hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => cases hpost; exact hpre
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => cases hpost; exact hpre
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => cases hpost; exact hpre
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => cases hpost; exact trace_pre_Datum3_3_2_5_2_s2 i hpre
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => cases hpost; exact trace_pre_Datum3_3_2_5_s5 i hpre
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => cases hpost; exact hpre
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => cases hpost; exact hpre
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => cases hpost; exact hpre
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po1_Datum3_Override : Contract.Compatible Datum3Contract OverrideContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => cases hpost; exact hpre
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => cases hpost; exact hpre
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => cases hpost; exact hpre
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => cases hpost; exact hpre
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => cases hpost; exact hpre
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => cases hpost; exact hpre
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => cases hpost; exact hpre
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => cases hpost; exact hpre
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => cases hpost; exact hpre
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => cases hpost; exact hpre
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => cases hpost; exact hpre
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => cases hpost; exact hpre
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => cases hpost; exact trace_pre_Override_3_2_2_1_1_1_s1 i hpre
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => cases hpost; exact trace_pre_Override_3_2_2_2_1_s1 i hpre
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => cases hpost; exact hpre
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => cases hpost; exact hpre
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => cases hpost; exact hpre
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => cases hpost; exact hpre
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => cases hpost; exact hpre
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => cases hpost; exact hpre
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => cases hpost; exact hpre
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => cases hpost; exact hpre
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po1_Override_Payload : Contract.Compatible OverrideContract PayloadContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => cases hpost; exact hpre
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => cases hpost; exact hpre
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => cases hpost; exact hpre
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => cases hpost; exact hpre
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => cases hpost; exact hpre
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => cases hpost; exact hpre
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => cases hpost; exact hpre
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => cases hpost; exact trace_pre_Payload_3_14_s6 i hpre
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => cases hpost; exact hpre
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => cases hpost; exact trace_pre_Payload_3_2_1_s5 i hpre
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => cases hpost; exact hpre
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => cases hpost; exact hpre
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => cases hpost; exact trace_pre_Payload_3_2_2_1_s1 i hpre
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => cases hpost; exact trace_pre_Payload_3_2_2_s2 i hpre
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => cases hpost; exact hpre
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => cases hpost; exact hpre
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => cases hpost; exact hpre
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => cases hpost; exact hpre
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => cases hpost; exact hpre
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => cases hpost; exact hpre
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => cases hpost; exact hpre
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => cases hpost; exact hpre
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => cases hpost; exact hpre
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po1_Payload_TrainComplete : Contract.Compatible PayloadContract TrainCompleteContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => cases hpost; exact hpre
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => cases hpost; exact hpre
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => cases hpost; exact hpre
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => cases hpost; exact hpre
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => cases hpost; exact hpre
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => cases hpost; exact trace_pre_TrainComplete_3_14_s3 i hpre
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => cases hpost; exact hpre
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => cases hpost; exact hpre
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => cases hpost; exact hpre
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => cases hpost; exact hpre
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => cases hpost; exact hpre
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => cases hpost; exact hpre
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => cases hpost; exact hpre
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => cases hpost; exact hpre
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => cases hpost; exact hpre
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => cases hpost; exact hpre
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => cases hpost; exact hpre
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => cases hpost; exact hpre
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => cases hpost; exact hpre
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => cases hpost; exact trace_pre_TrainComplete_3_8_4_s1 i hpre
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po1_TrainComplete_Waypoint : Contract.Compatible TrainCompleteContract WaypointContract := by
  intro m m' hpre hpost
  cases m with
  | req_3_1_1_2_s1 i => cases hpost; exact hpre
  | res_3_1_1_2_s1 o => cases hpost; exact trivial
  | req_3_10_1_s1 i => cases hpost; exact hpre
  | res_3_10_1_s1 o => cases hpost; exact trivial
  | req_3_10_3_s1 i => cases hpost; exact hpre
  | res_3_10_3_s1 o => cases hpost; exact trivial
  | req_3_12_6_s1 i => cases hpost; exact hpre
  | res_3_12_6_s1 o => cases hpost; exact trivial
  | req_3_12_7_s1 i => cases hpost; exact hpre
  | res_3_12_7_s1 o => cases hpost; exact trivial
  | req_3_13_1_s4 i => cases hpost; exact hpre
  | res_3_13_1_s4 o => cases hpost; exact trivial
  | req_3_14_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_14_s3 o => cases hpost; exact trivial
  | req_3_14_s5 i => cases hpost; exact hpre
  | res_3_14_s5 o => cases hpost; exact trivial
  | req_3_14_s6 i => cases hpost; exact hpre
  | res_3_14_s6 o => cases hpost; exact trivial
  | req_3_15_1_5_s1 i => cases hpost; exact hpre
  | res_3_15_1_5_s1 o => cases hpost; exact trivial
  | req_3_2_1_1_1_s2 i => cases hpost; exact trace_pre_Waypoint_3_2_1_1_1_s2 i hpre
  | res_3_2_1_1_1_s2 o => cases hpost; exact trivial
  | req_3_2_1_s5 i => cases hpost; exact hpre
  | res_3_2_1_s5 o => cases hpost; exact trivial
  | req_3_2_1_s6 i => cases hpost; exact hpre
  | res_3_2_1_s6 o => cases hpost; exact trivial
  | req_3_2_11_s1 i => cases hpost; exact hpre
  | res_3_2_11_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_3_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_3_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_5_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_5_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_1_s2 i => cases hpost; exact hpre
  | res_3_2_2_1_s2 o => cases hpost; exact trivial
  | req_3_2_2_2_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_2_s1 i => cases hpost; exact hpre
  | res_3_2_2_2_s1 o => cases hpost; exact trivial
  | req_3_2_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_2_s2 i => cases hpost; exact hpre
  | res_3_2_2_s2 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s3 i => cases hpost; exact hpre
  | res_3_2_3_1_s3 o => cases hpost; exact trivial
  | req_3_2_3_1_s4 i => cases hpost; exact hpre
  | res_3_2_3_1_s4 o => cases hpost; exact trivial
  | req_3_2_3_2_s1 i => cases hpost; exact hpre
  | res_3_2_3_2_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_3_s2 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s1 i => cases hpost; exact hpre
  | res_3_2_5_2_s1 o => cases hpost; exact trivial
  | req_3_2_5_2_s2 i => cases hpost; exact hpre
  | res_3_2_5_2_s2 o => cases hpost; exact trivial
  | req_3_2_5_s5 i => cases hpost; exact hpre
  | res_3_2_5_s5 o => cases hpost; exact trivial
  | req_3_2_5_s6 i => cases hpost; exact hpre
  | res_3_2_5_s6 o => cases hpost; exact trivial
  | req_3_3_1_4_s2 i => cases hpost; exact hpre
  | res_3_3_1_4_s2 o => cases hpost; exact trivial
  | req_3_3_1_6_s2 i => cases hpost; exact hpre
  | res_3_3_1_6_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_7_s1 i => cases hpost; exact hpre
  | res_3_4_7_s1 o => cases hpost; exact trivial
  | req_3_8_4_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_8_4_s1 o => cases hpost; exact trivial

theorem po2_DatumSys : Contract.Refines (((((((((((ElapseMicroContract).seq ModeContract).seq DatumContract).seq Datum2Contract).seq ImageryDatumContract).seq MessageContract).seq Datum3Contract).seq OverrideContract).seq PayloadContract).seq TrainCompleteContract).seq WaypointContract) DatumSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_3_1_1_2_s1 i => exact trace_pre_ElapseMicro_3_1_1_2_s1 i h
    | res_3_1_1_2_s1 o => cases h
    | req_3_10_1_s1 i => exact h
    | res_3_10_1_s1 o => cases h
    | req_3_10_3_s1 i => exact h
    | res_3_10_3_s1 o => cases h
    | req_3_12_6_s1 i => exact trace_pre_ElapseMicro_3_12_6_s1 i h
    | res_3_12_6_s1 o => cases h
    | req_3_12_7_s1 i => exact trace_pre_ElapseMicro_3_12_7_s1 i h
    | res_3_12_7_s1 o => cases h
    | req_3_13_1_s4 i => exact h
    | res_3_13_1_s4 o => cases h
    | req_3_14_s3 i => exact h
    | res_3_14_s3 o => cases h
    | req_3_14_s5 i => exact h
    | res_3_14_s5 o => cases h
    | req_3_14_s6 i => exact h
    | res_3_14_s6 o => cases h
    | req_3_15_1_5_s1 i => exact h
    | res_3_15_1_5_s1 o => cases h
    | req_3_2_1_1_1_s2 i => exact h
    | res_3_2_1_1_1_s2 o => cases h
    | req_3_2_1_s5 i => exact h
    | res_3_2_1_s5 o => cases h
    | req_3_2_1_s6 i => exact h
    | res_3_2_1_s6 o => cases h
    | req_3_2_11_s1 i => exact h
    | res_3_2_11_s1 o => cases h
    | req_3_2_2_1_1_1_s1 i => exact h
    | res_3_2_2_1_1_1_s1 o => cases h
    | req_3_2_2_1_1_s1 i => exact h
    | res_3_2_2_1_1_s1 o => cases h
    | req_3_2_2_1_2_s1 i => exact h
    | res_3_2_2_1_2_s1 o => cases h
    | req_3_2_2_1_3_s1 i => exact h
    | res_3_2_2_1_3_s1 o => cases h
    | req_3_2_2_1_5_1_s1 i => exact h
    | res_3_2_2_1_5_1_s1 o => cases h
    | req_3_2_2_1_5_1_s2 i => exact h
    | res_3_2_2_1_5_1_s2 o => cases h
    | req_3_2_2_1_s1 i => exact h
    | res_3_2_2_1_s1 o => cases h
    | req_3_2_2_1_s2 i => exact h
    | res_3_2_2_1_s2 o => cases h
    | req_3_2_2_2_1_s1 i => exact h
    | res_3_2_2_2_1_s1 o => cases h
    | req_3_2_2_2_s1 i => exact h
    | res_3_2_2_2_s1 o => cases h
    | req_3_2_2_3_1_s1 i => exact h
    | res_3_2_2_3_1_s1 o => cases h
    | req_3_2_2_s2 i => exact h
    | res_3_2_2_s2 o => cases h
    | req_3_2_3_1_s1 i => exact h
    | res_3_2_3_1_s1 o => cases h
    | req_3_2_3_1_s3 i => exact trace_pre_ElapseMicro_3_2_3_1_s3 i h
    | res_3_2_3_1_s3 o => cases h
    | req_3_2_3_1_s4 i => exact h
    | res_3_2_3_1_s4 o => cases h
    | req_3_2_3_2_s1 i => exact h
    | res_3_2_3_2_s1 o => cases h
    | req_3_2_3_3_s1 i => exact h
    | res_3_2_3_3_s1 o => cases h
    | req_3_2_3_3_s2 i => exact h
    | res_3_2_3_3_s2 o => cases h
    | req_3_2_3_s1 i => exact h
    | res_3_2_3_s1 o => cases h
    | req_3_2_5_2_s1 i => exact h
    | res_3_2_5_2_s1 o => cases h
    | req_3_2_5_2_s2 i => exact h
    | res_3_2_5_2_s2 o => cases h
    | req_3_2_5_s5 i => exact h
    | res_3_2_5_s5 o => cases h
    | req_3_2_5_s6 i => exact h
    | res_3_2_5_s6 o => cases h
    | req_3_3_1_4_s2 i => exact h
    | res_3_3_1_4_s2 o => cases h
    | req_3_3_1_6_s2 i => exact h
    | res_3_3_1_6_s2 o => cases h
    | req_3_4_3_s1 i => exact h
    | res_3_4_3_s1 o => cases h
    | req_3_4_7_s1 i => exact h
    | res_3_4_7_s1 o => cases h
    | req_3_8_4_s1 i => exact h
    | res_3_8_4_s1 o => cases h
  · intro m z hpre h
    obtain ⟨y10, ⟨y9, ⟨y8, ⟨y7, ⟨y6, ⟨y5, ⟨y4, ⟨y3, ⟨y2, ⟨y1, h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩ := h
    cases m with
    | req_3_1_1_2_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_3_1_1_2_s1 i o hpre h1⟩
    | res_3_1_1_2_s1 o => cases hpre
    | req_3_10_1_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum_3_10_1_s1 i o hpre h3⟩
    | res_3_10_1_s1 o => cases hpre
    | req_3_10_3_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum2_3_10_3_s1 i o hpre h4⟩
    | res_3_10_3_s1 o => cases hpre
    | req_3_12_6_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_3_12_6_s1 i o hpre h1⟩
    | res_3_12_6_s1 o => cases hpre
    | req_3_12_7_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_3_12_7_s1 i o hpre h1⟩
    | res_3_12_7_s1 o => cases hpre
    | req_3_13_1_s4 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Mode_3_13_1_s4 i o hpre h2⟩
    | res_3_13_1_s4 o => cases hpre
    | req_3_14_s3 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; obtain ⟨o, rfl, h10⟩ := h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_TrainComplete_3_14_s3 i o hpre h10⟩
    | res_3_14_s3 o => cases hpre
    | req_3_14_s5 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Mode_3_14_s5 i o hpre h2⟩
    | res_3_14_s5 o => cases hpre
    | req_3_14_s6 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; obtain ⟨o, rfl, h9⟩ := h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Payload_3_14_s6 i o hpre h9⟩
    | res_3_14_s6 o => cases hpre
    | req_3_15_1_5_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Mode_3_15_1_5_s1 i o hpre h2⟩
    | res_3_15_1_5_s1 o => cases hpre
    | req_3_2_1_1_1_s2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; obtain ⟨o, rfl, h11⟩ := h11
      exact Exists.intro _ ⟨rfl, trace_post_Waypoint_3_2_1_1_1_s2 i o hpre h11⟩
    | res_3_2_1_1_1_s2 o => cases hpre
    | req_3_2_1_s5 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; obtain ⟨o, rfl, h9⟩ := h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Payload_3_2_1_s5 i o hpre h9⟩
    | res_3_2_1_s5 o => cases hpre
    | req_3_2_1_s6 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum_3_2_1_s6 i o hpre h3⟩
    | res_3_2_1_s6 o => cases hpre
    | req_3_2_11_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum2_3_2_11_s1 i o hpre h4⟩
    | res_3_2_11_s1 o => cases hpre
    | req_3_2_2_1_1_1_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; obtain ⟨o, rfl, h8⟩ := h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Override_3_2_2_1_1_1_s1 i o hpre h8⟩
    | res_3_2_2_1_1_1_s1 o => cases hpre
    | req_3_2_2_1_1_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Mode_3_2_2_1_1_s1 i o hpre h2⟩
    | res_3_2_2_1_1_s1 o => cases hpre
    | req_3_2_2_1_2_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Mode_3_2_2_1_2_s1 i o hpre h2⟩
    | res_3_2_2_1_2_s1 o => cases hpre
    | req_3_2_2_1_3_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Mode_3_2_2_1_3_s1 i o hpre h2⟩
    | res_3_2_2_1_3_s1 o => cases hpre
    | req_3_2_2_1_5_1_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum_3_2_2_1_5_1_s1 i o hpre h3⟩
    | res_3_2_2_1_5_1_s1 o => cases hpre
    | req_3_2_2_1_5_1_s2 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Mode_3_2_2_1_5_1_s2 i o hpre h2⟩
    | res_3_2_2_1_5_1_s2 o => cases hpre
    | req_3_2_2_1_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; obtain ⟨o, rfl, h9⟩ := h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Payload_3_2_2_1_s1 i o hpre h9⟩
    | res_3_2_2_1_s1 o => cases hpre
    | req_3_2_2_1_s2 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum2_3_2_2_1_s2 i o hpre h4⟩
    | res_3_2_2_1_s2 o => cases hpre
    | req_3_2_2_2_1_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; obtain ⟨o, rfl, h8⟩ := h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Override_3_2_2_2_1_s1 i o hpre h8⟩
    | res_3_2_2_2_1_s1 o => cases hpre
    | req_3_2_2_2_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum_3_2_2_2_s1 i o hpre h3⟩
    | res_3_2_2_2_s1 o => cases hpre
    | req_3_2_2_3_1_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Mode_3_2_2_3_1_s1 i o hpre h2⟩
    | res_3_2_2_3_1_s1 o => cases hpre
    | req_3_2_2_s2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; obtain ⟨o, rfl, h9⟩ := h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Payload_3_2_2_s2 i o hpre h9⟩
    | res_3_2_2_s2 o => cases hpre
    | req_3_2_3_1_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum3_3_2_3_1_s1 i o hpre h7⟩
    | res_3_2_3_1_s1 o => cases hpre
    | req_3_2_3_1_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_3_2_3_1_s3 i o hpre h1⟩
    | res_3_2_3_1_s3 o => cases hpre
    | req_3_2_3_1_s4 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ImageryDatum_3_2_3_1_s4 i o hpre h5⟩
    | res_3_2_3_1_s4 o => cases hpre
    | req_3_2_3_2_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ImageryDatum_3_2_3_2_s1 i o hpre h5⟩
    | res_3_2_3_2_s1 o => cases hpre
    | req_3_2_3_3_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum2_3_2_3_3_s1 i o hpre h4⟩
    | res_3_2_3_3_s1 o => cases hpre
    | req_3_2_3_3_s2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Message_3_2_3_3_s2 i o hpre h6⟩
    | res_3_2_3_3_s2 o => cases hpre
    | req_3_2_3_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum_3_2_3_s1 i o hpre h3⟩
    | res_3_2_3_s1 o => cases hpre
    | req_3_2_5_2_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Message_3_2_5_2_s1 i o hpre h6⟩
    | res_3_2_5_2_s1 o => cases hpre
    | req_3_2_5_2_s2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum3_3_2_5_2_s2 i o hpre h7⟩
    | res_3_2_5_2_s2 o => cases hpre
    | req_3_2_5_s5 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum3_3_2_5_s5 i o hpre h7⟩
    | res_3_2_5_s5 o => cases hpre
    | req_3_2_5_s6 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Message_3_2_5_s6 i o hpre h6⟩
    | res_3_2_5_s6 o => cases hpre
    | req_3_3_1_4_s2 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum2_3_3_1_4_s2 i o hpre h4⟩
    | res_3_3_1_4_s2 o => cases hpre
    | req_3_3_1_6_s2 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Datum2_3_3_1_6_s2 i o hpre h4⟩
    | res_3_3_1_6_s2 o => cases hpre
    | req_3_4_3_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Message_3_4_3_s1 i o hpre h6⟩
    | res_3_4_3_s1 o => cases hpre
    | req_3_4_7_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ImageryDatum_3_4_7_s1 i o hpre h5⟩
    | res_3_4_7_s1 o => cases hpre
    | req_3_8_4_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; obtain ⟨o, rfl, h10⟩ := h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_TrainComplete_3_8_4_s1 i o hpre h10⟩
    | res_3_8_4_s1 o => cases hpre

theorem system_sound_DatumSys {f1 : DatumSysMsg → DatumSysMsg} {f2 : DatumSysMsg → DatumSysMsg} {f3 : DatumSysMsg → DatumSysMsg} {f4 : DatumSysMsg → DatumSysMsg} {f5 : DatumSysMsg → DatumSysMsg} {f6 : DatumSysMsg → DatumSysMsg} {f7 : DatumSysMsg → DatumSysMsg} {f8 : DatumSysMsg → DatumSysMsg} {f9 : DatumSysMsg → DatumSysMsg} {f10 : DatumSysMsg → DatumSysMsg} {f11 : DatumSysMsg → DatumSysMsg}
    (h1 : ElapseMicroContract.Satisfies f1)
    (h2 : ModeContract.Satisfies f2)
    (h3 : DatumContract.Satisfies f3)
    (h4 : Datum2Contract.Satisfies f4)
    (h5 : ImageryDatumContract.Satisfies f5)
    (h6 : MessageContract.Satisfies f6)
    (h7 : Datum3Contract.Satisfies f7)
    (h8 : OverrideContract.Satisfies f8)
    (h9 : PayloadContract.Satisfies f9)
    (h10 : TrainCompleteContract.Satisfies f10)
    (h11 : WaypointContract.Satisfies f11) :
    DatumSysSystemSpec.Satisfies (f11 ∘ (f10 ∘ (f9 ∘ (f8 ∘ (f7 ∘ (f6 ∘ (f5 ∘ (f4 ∘ (f3 ∘ (f2 ∘ f1)))))))))) :=
  Contract.system_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Mode po1_Mode_Datum) po1_Datum_Datum2) po1_Datum2_ImageryDatum) po1_ImageryDatum_Message) po1_Message_Datum3) po1_Datum3_Override) po1_Override_Payload) po1_Payload_TrainComplete) po1_TrainComplete_Waypoint) po2_DatumSys (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Mode po1_Mode_Datum) po1_Datum_Datum2) po1_Datum2_ImageryDatum) po1_ImageryDatum_Message) po1_Message_Datum3) po1_Datum3_Override) po1_Override_Payload) po1_Payload_TrainComplete) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Mode po1_Mode_Datum) po1_Datum_Datum2) po1_Datum2_ImageryDatum) po1_ImageryDatum_Message) po1_Message_Datum3) po1_Datum3_Override) po1_Override_Payload) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Mode po1_Mode_Datum) po1_Datum_Datum2) po1_Datum2_ImageryDatum) po1_ImageryDatum_Message) po1_Message_Datum3) po1_Datum3_Override) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Mode po1_Mode_Datum) po1_Datum_Datum2) po1_Datum2_ImageryDatum) po1_ImageryDatum_Message) po1_Message_Datum3) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Mode po1_Mode_Datum) po1_Datum_Datum2) po1_Datum2_ImageryDatum) po1_ImageryDatum_Message) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Mode po1_Mode_Datum) po1_Datum_Datum2) po1_Datum2_ImageryDatum) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Mode po1_Mode_Datum) po1_Datum_Datum2) (Contract.seq_sound (Contract.compat_seq po1_ElapseMicro_Mode po1_Mode_Datum) (Contract.seq_sound po1_ElapseMicro_Mode h1 h2) h3) h4) h5) h6) h7) h8) h9) h10) h11
