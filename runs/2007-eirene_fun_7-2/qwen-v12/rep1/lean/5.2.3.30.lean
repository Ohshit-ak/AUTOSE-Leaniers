import ContractForge
open ContractForge

-- 5.2.3.30: 5.2.3.30 A means to override the currently registered train number shall be provided to the newly registering driver. (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure TrainNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Driver where
  trainNumber : Option TrainNumber
  deriving DecidableEq, Repr

structure Input where
  currentTrainNumber : Option TrainNumber
  newDriver          : Driver
  override           : Bool
  deriving DecidableEq, Repr

structure Output where
  newDriver          : Driver
  overriding         : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.override = true
  post := fun i o => o.newDriver.trainNumber = i.newDriver.trainNumber ∧
                     (o.newDriver.trainNumber = some (i.currentTrainNumber.getD none) ↔ i.override) ∧
                     o.overriding = i.override

example : Spec.pre { currentTrainNumber := some { number := 52 }, newDriver := { trainNumber := none }, override := true } ∧
          Spec.post { currentTrainNumber := some { number := 52 }, newDriver := { trainNumber := none }, override := true }
                    { newDriver := { trainNumber := some { number := 52 } }, overriding := true } := by
  unfold Spec; decide
