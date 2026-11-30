import ContractForge
open ContractForge

-- 3.2.2.1.5/S1: TCS shall provide the capability to monitor specific telemetry elements real-time, and record all telemetry elements for future review and processing. [SSS140] TCS shall provide the capability to monitor AV adherence to the uplinked mission plan, detecting any deviations greater than 10% from projected flight path, and notifying the operator if deviations are detected. [SSS141] TCS shall provide the capability to monitor the status of all AV subsystems reporting status. [SSS142]
-- compiles: True · rejects_bad_example: True · checked: True

structure TelemetryElement where
  name   : String
  value  : Nat
  status : String
  deriving DecidableEq, Repr

structure MissionPlan where
  path : List String
  deriving DecidableEq, Repr

structure AVSubSystem where
  name  : String
  status: String
  deriving DecidableEq, Repr

structure Input where
  telemetryElements : List TelemetryElement
  missionPlan      : MissionPlan
  subsystems       : List AVSubSystem
  deriving DecidableEq, Repr

structure Output where
  monitoredElements : List TelemetryElement
  deviationsDetected : Bool
  subsystemStatus    : List AVSubSystem
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.telemetryElements.length > 0 ∧
                   i.missionPlan.path.length > 0 ∧
                   i.subsystems.length > 0
  post := fun i o => o.monitoredElements = i.telemetryElements ∧
                     o.deviationsDetected = (i.telemetryElements.any (fun e => 
                       e.value * 10 < (i.missionPlan.path.length - 1) ∨
                       e.value * 10 > (i.missionPlan.path.length - 1))) ∧
                     o.subsystemStatus = i.subsystems

example : Spec.pre { telemetryElements := [{ name := "speed", value := 50, status := "ok" }], missionPlan := { path := ["start", "mid", "end"] }, subsystems := [{ name := "engine", status := "ok" }] } ∧ Spec.post { telemetryElements := [{ name := "speed", value := 50, status := "ok" }], missionPlan := { path := ["start", "mid", "end"] }, subsystems := [{ name := "engine", status := "ok" }] } { monitoredElements := [{ name := "speed", value := 50, status := "ok" }], deviationsDetected := true, subsystemStatus := [{ name := "engine", status := "ok" }] } := by
  unfold Spec; decide
