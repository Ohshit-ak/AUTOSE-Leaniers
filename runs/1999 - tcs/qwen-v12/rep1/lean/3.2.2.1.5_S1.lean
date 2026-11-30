import ContractForge
open ContractForge

-- 3.2.2.1.5/S1: TCS shall provide the capability to monitor specific telemetry elements real-time, and record all telemetry elements for future review and processing. [SSS140] TCS shall provide the capability to monitor AV adherence to the uplinked mission plan, detecting any deviations greater than 10% from projected flight path, and notifying the operator if deviations are detected. [SSS141] TCS shall provide the capability to monitor the status of all AV subsystems reporting status. [SSS142]
-- compiles: True · rejects_bad_example: True · checked: True

structure TelemetryElement where
  name   : String
  value  : Nat
  deriving DecidableEq, Repr

structure Input where
  telemetryElements : List TelemetryElement
  missionPlan      : List TelemetryElement
  subsystemStatus  : List TelemetryElement
  deriving DecidableEq, Repr

structure Output where
  monitoredElements : List TelemetryElement
  deviationsDetected : Bool
  subsystemStatuses : List TelemetryElement
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.telemetryElements.Nodup ∧ i.missionPlan.Nodup ∧ i.subsystemStatus.Nodup
  post := fun i o =>
    (∀ te ∈ o.monitoredElements, te ∈ i.telemetryElements) ∧
    (o.deviationsDetected = true ↔
      ∃ te ∈ i.missionPlan, ∃ tei ∈ i.telemetryElements,
        tei.name = te.name ∧
        (te.value + 10 * te.value / 100 < tei.value) ∨
        (te.value - 10 * te.value / 100 > tei.value)) ∧
    (∀ ss ∈ o.subsystemStatuses, ss ∈ i.subsystemStatus)

example : Spec.pre { telemetryElements := [{ name := "altitude", value := 1000 }, { name := "speed", value := 500 }], missionPlan := [{ name := "altitude", value := 1050 }, { name := "speed", value := 550 }], subsystemStatus := [{ name := "power", value := 100 }, { name := "cooling", value := 90 }] } ∧ Spec.post { telemetryElements := [{ name := "altitude", value := 1000 }, { name := "speed", value := 500 }], missionPlan := [{ name := "altitude", value := 1050 }, { name := "speed", value := 550 }], subsystemStatus := [{ name := "power", value := 100 }, { name := "cooling", value := 90 }] } { monitoredElements := [{ name := "altitude", value := 1000 }, { name := "speed", value := 500 }], deviationsDetected := true, subsystemStatuses := [{ name := "power", value := 100 }, { name := "cooling", value := 90 }] } := by
  unfold Spec; decide
