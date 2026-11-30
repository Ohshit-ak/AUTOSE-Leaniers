import ContractForge
open ContractForge

-- 3.10.3/S1: The TCS software will provide the functionality and capability to receive, process, and disseminate video and telemetry data from the AV and payload; perform mission planning; monitor and control the payload; monitor and control the AV; and monitor and control the data links.

-- L0 spec

structure Input where
  videoData  : List String
  telemetry  : List String
  missionPlan : String
  monitorPayload : Bool
  monitorAV : Bool
  monitorDataLinks : Bool
  deriving DecidableEq, Repr

structure Output where
  processedVideoData  : List String
  processedTelemetry  : List String
  missionPlanStatus  : String
  payloadStatus      : String
  avStatus           : String
  dataLinksStatus    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.videoData.Nodup ∧ i.telemetry.Nodup ∧ i.missionPlan ≠ "" ∧
                   i.monitorPayload ∧ i.monitorAV ∧ i.monitorDataLinks
  post := fun i o => o.processedVideoData = i.videoData ∧
                     o.processedTelemetry = i.telemetry ∧
                     o.missionPlanStatus = "Completed" ∧
                     (o.payloadStatus = "Monitored and Controlled" ↔ i.monitorPayload) ∧
                     (o.avStatus = "Monitored and Controlled" ↔ i.monitorAV) ∧
                     (o.dataLinksStatus = "Monitored and Controlled" ↔ i.monitorDataLinks) ∧
                     (o.processedVideoData.Nodup ∧ o.processedTelemetry.Nodup)

example : Spec.pre { videoData := ["data1", "data2"], telemetry := ["info1", "info2"], missionPlan := "Plan1", monitorPayload := true, monitorAV := true, monitorDataLinks := true } ∧
          Spec.post { videoData := ["data1", "data2"], telemetry := ["info1", "info2"], missionPlan := "Plan1", monitorPayload := true, monitorAV := true, monitorDataLinks := true }
                    { processedVideoData := ["data1", "data2"], processedTelemetry := ["info1", "info2"], 
                      missionPlanStatus := "Completed", payloadStatus := "Monitored and Controlled", 
                      avStatus := "Monitored and Controlled", dataLinksStatus := "Monitored and Controlled" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { processedVideoData := x.videoData,
    processedTelemetry := x.telemetry,
    missionPlanStatus := "Completed",
    payloadStatus := if x.monitorPayload then "Monitored and Controlled" else "Not Monitored",
    avStatus := if x.monitorAV then "Monitored and Controlled" else "Not Monitored",
    dataLinksStatus := if x.monitorDataLinks then "Monitored and Controlled" else "Not Monitored" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
