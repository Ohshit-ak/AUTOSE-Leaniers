import ContractForge
open ContractForge

-- 3.10.3/S1: The TCS software will provide the functionality and capability to receive, process, and disseminate video and telemetry data from the AV and payload; perform mission planning; monitor and control the payload; monitor and control the AV; and monitor and control the data links.

-- L0 spec

structure Input where
  videoData : String
  telemetryData : String
  missionPlan : String
  payloadState : String
  avState : String
  dataLinks : List String
  deriving DecidableEq, Repr

structure Output where
  processedVideoData : String
  processedTelemetryData : String
  missionPlanStatus : String
  payloadControlStatus : String
  avControlStatus : String
  dataLinkStatus : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.videoData ≠ "" ∧ i.telemetryData ≠ "" ∧
                  i.missionPlan ≠ "" ∧ i.payloadState ≠ "" ∧
                  i.avState ≠ "" ∧ i.dataLinks.Nodup
  post := fun i o => o.processedVideoData = i.videoData ∧
                     o.processedTelemetryData = i.telemetryData ∧
                     (o.missionPlanStatus = "completed" ↔
                      i.missionPlan = "executed") ∧
                     (o.payloadControlStatus = "controlled" ↔
                      i.payloadState = "controlled") ∧
                     (o.avControlStatus = "controlled" ↔
                      i.avState = "controlled") ∧
                     o.dataLinkStatus.length = i.dataLinks.length ∧
                     o.dataLinkStatus.all (fun s => i.dataLinks.contains s)

example : Spec.pre { videoData := "data1", telemetryData := "data2", missionPlan := "executed", payloadState := "controlled", avState := "controlled", dataLinks := ["link1", "link2"] } ∧
          Spec.post { videoData := "data1", telemetryData := "data2", missionPlan := "executed", payloadState := "controlled", avState := "controlled", dataLinks := ["link1", "link2"] }
                    { processedVideoData := "data1", processedTelemetryData := "data2", missionPlanStatus := "completed", payloadControlStatus := "controlled", avControlStatus := "controlled", dataLinkStatus := ["link1", "link2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { processedVideoData := x.videoData,
    processedTelemetryData := x.telemetryData,
    missionPlanStatus := if x.missionPlan = "executed" then "completed" else "not completed",
    payloadControlStatus := if x.payloadState = "controlled" then "controlled" else "not controlled",
    avControlStatus := if x.avState = "controlled" then "controlled" else "not controlled",
    dataLinkStatus := x.dataLinks }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
