import ContractForge
open ContractForge

-- 3.10.1/S1: The TCS hardware will provide the functionality and capability to receive, process, and disseminate video and telemetry data from the AV and payload; perform mission planning; monitor and control the payload; monitor and control the AV; and monitor and control the data links.
-- compiles: True · rejects_bad_example: True · checked: True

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
