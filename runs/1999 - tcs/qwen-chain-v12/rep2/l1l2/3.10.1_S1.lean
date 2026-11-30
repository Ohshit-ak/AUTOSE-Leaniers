import ContractForge
open ContractForge

-- 3.10.1/S1: The TCS hardware will provide the functionality and capability to receive, process, and disseminate video and telemetry data from the AV and payload; perform mission planning; monitor and control the payload; monitor and control the AV; and monitor and control the data links.

-- L0 spec

structure Input where
  videoData  : String
  telemetry  : String
  missionPlan: String
  payload    : String
  av         : String
  dataLinks  : String
  deriving DecidableEq, Repr

structure Output where
  processedVideoData  : String
  processedTelemetry  : String
  missionPlanProcessed: String
  payloadControl      : String
  avControl           : String
  dataLinksControl    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.videoData ≠ "" ∧ i.telemetry ≠ "" ∧
                  i.missionPlan ≠ "" ∧ i.payload ≠ "" ∧
                  i.av ≠ "" ∧ i.dataLinks ≠ ""
  post := fun i o => (o.processedVideoData = i.videoData ∧
                      o.processedTelemetry = i.telemetry ∧
                      o.missionPlanProcessed = i.missionPlan ∧
                      o.payloadControl = i.payload ∧
                      o.avControl = i.av ∧
                      o.dataLinksControl = i.dataLinks) ↔
                   (i.videoData ≠ "" ∧ i.telemetry ≠ "" ∧
                    i.missionPlan ≠ "" ∧ i.payload ≠ "" ∧
                    i.av ≠ "" ∧ i.dataLinks ≠ "")

example : Spec.pre { videoData := "data1", telemetry := "data2", missionPlan := "plan1", payload := "ctrl1", av := "ctrl2", dataLinks := "ctrl3" } ∧
          Spec.post { videoData := "data1", telemetry := "data2", missionPlan := "plan1", payload := "ctrl1", av := "ctrl2", dataLinks := "ctrl3" }
                    { processedVideoData := "data1", processedTelemetry := "data2", missionPlanProcessed := "plan1", payloadControl := "ctrl1", avControl := "ctrl2", dataLinksControl := "ctrl3" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { processedVideoData := x.videoData,
    processedTelemetry := x.telemetry,
    missionPlanProcessed := x.missionPlan,
    payloadControl := x.payload,
    avControl := x.av,
    dataLinksControl := x.dataLinks }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
