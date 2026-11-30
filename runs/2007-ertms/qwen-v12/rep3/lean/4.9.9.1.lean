import ContractForge
open ContractForge

-- 4.9.9.1: The on board shall be capable of sending train data to the trackside after confirmation by the driver, or when entering the RBC area
-- compiles: True · rejects_bad_example: None · checked: True

structure TrainData where
  speed   : Nat
  location: String
  deriving DecidableEq, Repr

structure Input where
  confirmed : Bool
  enteringRBC: Bool
  data      : Option TrainData
  deriving DecidableEq, Repr

structure Output where
  sentToTrackside : Bool
  data            : Option TrainData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.confirmed ∨ i.enteringRBC
  post := fun i o => (o.sentToTrackside = true ↔
    (i.confirmed = true ∧ i.data.isSome) ∨
    (i.enteringRBC = true ∧ i.data.isSome))

example : Spec.pre { confirmed := true, enteringRBC := false, data := some { speed := 50, location := "A1" } } ∧
          Spec.post { confirmed := true, enteringRBC := false, data := some { speed := 50, location := "A1" } }
                    { sentToTrackside := true, data := some { speed := 50, location := "A1" } } := by
  unfold Spec; decide
