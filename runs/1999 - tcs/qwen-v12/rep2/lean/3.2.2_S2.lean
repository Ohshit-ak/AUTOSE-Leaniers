import ContractForge
open ContractForge

-- 3.2.2/S2: While flying two MAE AVs Beyond Line Of Sight (BLOS), the TCS shall provide full control functionality of each AV. [SSS108] AV specific components used to perform ground based closed loop command and control functions for TCS shall be initialized upon operator selection of a specific AV. [SSS109] The TCS shall transmit command and control information to the AV via the uplink to the AV [SSS110], and receive AV telemetry and payload information via downlink from the AV [SSS111].
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  av1 : String
  av2 : String
  selectedAv : String
  deriving DecidableEq, Repr

structure Output where
  av1Initialized : Bool
  av2Initialized : Bool
  deriving DecidableEq, Repr

-- IMPL: TCS initializes specific AV components upon selection

def Spec : Contract Input Output where
  pre  := fun i => i.av1 ≠ "" ∧ i.av2 ≠ ""
  post := fun i o => (o.av1Initialized = true ↔ i.selectedAv = i.av1) ∧
                     (o.av2Initialized = true ↔ i.selectedAv = i.av2)

example : Spec.pre { av1 := "AV1", av2 := "AV2", selectedAv := "AV1" } ∧
          Spec.post { av1 := "AV1", av2 := "AV2", selectedAv := "AV1" }
                    { av1Initialized := true, av2Initialized := false } := by
  unfold Spec; decide
