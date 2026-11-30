import ContractForge
open ContractForge

-- 4.1.2.10: Current train data shall be stored (except at transition to shunting) in the ETCS equipment until the traction unit is not operative.
-- compiles: True · rejects_bad_example: None · checked: True

structure TrainData where
  id : Nat
  speed : Nat
  position : Nat
  deriving DecidableEq, Repr

structure Input where
  trainData : TrainData
  tractionUnitOperative : Bool
  deriving DecidableEq, Repr

structure Output where
  trainData : TrainData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tractionUnitOperative
  post := fun i o => o.trainData = i.trainData ∧
                     (i.tractionUnitOperative →
                      o.trainData.id = i.trainData.id ∧
                      o.trainData.speed = i.trainData.speed ∧
                      o.trainData.position = i.trainData.position) ∧
                     (¬i.tractionUnitOperative →
                      o.trainData.id = 0 ∧ o.trainData.speed = 0 ∧ o.trainData.position = 0)

example : Spec.pre { trainData := { id := 1, speed := 50, position := 1000 }, tractionUnitOperative := true } ∧ Spec.post { trainData := { id := 1, speed := 50, position := 1000 }, tractionUnitOperative := true } { trainData := { id := 1, speed := 50, position := 1000 } } := by
  unfold Spec; decide
