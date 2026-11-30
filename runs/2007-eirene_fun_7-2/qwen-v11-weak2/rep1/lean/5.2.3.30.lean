import ContractForge
open ContractForge

-- 5.2.3.30: 5.2.3.30 A means to override the currently registered train number shall be provided to the newly registering driver. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure TrainNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Driver where
  id      : Nat
  trainNo : Option TrainNumber
  deriving DecidableEq, Repr

structure Input where
  currentDriver : Driver
  newDriver     : Driver
  override      : Bool
  deriving DecidableEq, Repr

structure Output where
  currentDriver : Driver
  newDriver     : Driver
  overriding    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.override = true ∧ i.currentDriver.id = i.newDriver.id
  post := fun i o => o.currentDriver = i.currentDriver ∧
                     o.newDriver = { i.newDriver with trainNo := i.currentDriver.trainNo } ∧
                     o.overriding = true

example : Spec.pre { currentDriver := { id := 1, trainNo := some { number := 123 } },
                     newDriver := { id := 1, trainNo := none }, override := true } ∧
          Spec.post { currentDriver := { id := 1, trainNo := some { number := 123 } },
                      newDriver := { id := 1, trainNo := none }, override := true }
                    { currentDriver := { id := 1, trainNo := some { number := 123 } },
                      newDriver := { id := 1, trainNo := some { number := 123 } }, overriding := true } := by
  unfold Spec; decide
