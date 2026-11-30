import ContractForge
open ContractForge

-- 4.9.9.1: The on board shall be capable of sending train data to the trackside after confirmation by the driver, or when entering the RBC area
-- compiles: True · rejects_bad_example: True · checked: True

structure TrainData where
  speed   : Nat
  location: String
  deriving DecidableEq, Repr

structure Input where
  confirmed : Bool
  enteringRBCArea : Bool
  trainData : TrainData
  deriving DecidableEq, Repr

structure Output where
  sentToTrackside : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.confirmed ∨ i.enteringRBCArea
  post := fun i o => o.sentToTrackside ↔
    (i.confirmed = true ∧ i.trainData.speed ≤ 100) ∨
    (i.enteringRBCArea = true ∧ i.trainData.location = "RBC")

example : Spec.pre { confirmed := true, enteringRBCArea := false,
                     trainData := { speed := 50, location := "RBC" } } ∧
          Spec.post { confirmed := true, enteringRBCArea := false,
                      trainData := { speed := 50, location := "RBC" } }
                    { sentToTrackside := true } := by
  unfold Spec; decide
