import ContractForge
open ContractForge

-- 3.2.2/S2: While flying two MAE AVs Beyond Line Of Sight (BLOS), the TCS shall provide full control functionality of each AV. [SSS108] AV specific components used to perform ground based closed loop command and control functions for TCS shall be initialized upon operator selection of a specific AV. [SSS109] The TCS shall transmit command and control information to the AV via the uplink to the AV [SSS110], and receive AV telemetry and payload information via downlink from the AV [SSS111].
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  av1_id : Nat
  av2_id : Nat
  operator_selection : String
  deriving DecidableEq, Repr

structure Output where
  av1_control : Bool
  av2_control : Bool
  telemetry_received : Bool
  payload_received : Bool
  deriving DecidableEq, Repr

-- IMPL: TCS uses ground based closed loop command and control functions to initialize AV components upon operator selection.

def Spec : Contract Input Output where
  pre  := fun i => i.operator_selection = "AV1" ∨ i.operator_selection = "AV2"
  post := fun i o => (i.operator_selection = "AV1" → o.av1_control = true) ∧
                     (i.operator_selection = "AV2" → o.av2_control = true) ∧
                     o.telemetry_received = true ∧
                     o.payload_received = true ∧
                     (o.av1_control = true ↔ i.operator_selection = "AV1") ∧
                     (o.av2_control = true ↔ i.operator_selection = "AV2")

example : Spec.pre { av1_id := 1, av2_id := 2, operator_selection := "AV1" } ∧
          Spec.post { av1_id := 1, av2_id := 2, operator_selection := "AV1" }
                    { av1_control := true, av2_control := false, telemetry_received := true, payload_received := true } := by
  unfold Spec; decide
