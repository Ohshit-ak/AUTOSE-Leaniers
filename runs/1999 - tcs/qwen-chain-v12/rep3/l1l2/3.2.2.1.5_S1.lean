import ContractForge
open ContractForge

-- 3.2.2.1.5/S1: TCS shall provide the capability to monitor specific telemetry elements real-time, and record all telemetry elements for future review and processing. [SSS140] TCS shall provide the capability to monitor AV adherence to the uplinked mission plan, detecting any deviations greater than 10% from projected flight path, and notifying the operator if deviations are detected. [SSS141] TCS shall provide the capability to monitor the status of all AV subsystems reporting status. [SSS142]

-- L0 spec

structure TelemetryElement where
  name   : String
  value  : Nat
  deriving DecidableEq, Repr

structure Input where
  telemetryElements : List TelemetryElement
  missionPlan      : List Nat
  subsystemStatus  : List Bool
  deriving DecidableEq, Repr

structure Output where
  monitoredElements : List TelemetryElement
  deviationsDetected : Bool
  subsystemStatusReport : List Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.telemetryElements.Nodup ∧ i.missionPlan.Nodup ∧ i.subsystemStatus.Nodup
  post := fun i o =>
    o.monitoredElements = i.telemetryElements ∧
    o.subsystemStatusReport = i.subsystemStatus ∧
    (o.deviationsDetected = true ↔
      ∃ elem ∈ i.telemetryElements, ∃ plan ∈ i.missionPlan,
        (Nat.add (Nat.sub (elem.value) plan) plan) > 10 * plan) ∧
    (o.deviationsDetected = false → o.subsystemStatusReport = i.subsystemStatus)

example : Spec.pre { telemetryElements := [{ name := "Altitude", value := 1000 }, { name := "Speed", value := 500 }], missionPlan := [1000, 500], subsystemStatus := [] } ∧ Spec.post { telemetryElements := [{ name := "Altitude", value := 1000 }, { name := "Speed", value := 500 }], missionPlan := [1000, 500], subsystemStatus := [] } { monitoredElements := [{ name := "Altitude", value := 1000 }, { name := "Speed", value := 500 }], deviationsDetected := false, subsystemStatusReport := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  monitoredElements : List TelemetryElement
  deviationsDetected : Bool
  missionPlan : List Nat
  subsystemStatusReport : List Bool
  deriving DecidableEq, Repr

def ComputeMonitoredElementsContract : Contract Input Mid where
  pre  := fun i => i.telemetryElements.Nodup ∧ i.missionPlan.Nodup ∧ i.subsystemStatus.Nodup
  post := fun i m => (m.monitoredElements = i.telemetryElements ∧
                     m.deviationsDetected = false → m.subsystemStatusReport = i.subsystemStatus) ∧ m.missionPlan = i.missionPlan

def ReportSubsystemStatusContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.monitoredElements = m.monitoredElements ∧
                     o.subsystemStatusReport = m.subsystemStatusReport ∧
                     (o.deviationsDetected = true ↔
                       ∃ elem ∈ m.monitoredElements, ∃ plan ∈ m.missionPlan,
                         (Nat.add (Nat.sub (elem.value) plan) plan) > 10 * plan)
