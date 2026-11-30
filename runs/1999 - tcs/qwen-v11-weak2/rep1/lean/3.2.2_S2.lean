import ContractForge
open ContractForge

-- 3.2.2/S2: While flying two MAE AVs Beyond Line Of Sight (BLOS), the TCS shall provide full control functionality of each AV. [SSS108] AV specific components used to perform ground based closed loop command and control functions for TCS shall be initialized upon operator selection of a specific AV. [SSS109] The TCS shall transmit command and control information to the AV via the uplink to the AV [SSS110], and receive AV telemetry and payload information via downlink from the AV [SSS111].
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  av1 : String
  av2 : String
  selectedAv : String
  deriving DecidableEq, Repr

structure Output where
  av1Control : Bool
  av2Control : Bool
  telemetryReceived : Bool
  payloadReceived : Bool
  deriving DecidableEq, Repr

-- IMPL: TCS shall provide full control functionality of each AV and transmit/receive data
def Spec : Contract Input Output where
  pre  := fun i => i.av1 ≠ "" ∧ i.av2 ≠ ""
  post := fun i o => (o.av1Control = true ∧ o.av2Control = true) ∧
                     (o.telemetryReceived = true ∧ o.payloadReceived = true) ∧
                     (o.av1Control = true ↔ i.selectedAv = i.av1) ∧
                     (o.av2Control = true ↔ i.selectedAv = i.av2) ∧
                     (o.telemetryReceived = true ↔
                      (i.av1 = i.selectedAv ∨ i.av2 = i.selectedAv)) ∧
                     (o.payloadReceived = true ↔
                      (i.av1 = i.selectedAv ∨ i.av2 = i.selectedAv))

example : Spec.pre { av1 := "MAE1", av2 := "MAE2", selectedAv := "MAE1" } ∧
          Spec.post { av1 := "MAE1", av2 := "MAE2", selectedAv := "MAE1" }
                    { av1Control := true, av2Control := false, telemetryReceived := true, payloadReceived := true } := by
  unfold Spec; decide
