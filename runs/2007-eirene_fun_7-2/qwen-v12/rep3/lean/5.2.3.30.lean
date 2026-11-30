import ContractForge
open ContractForge

-- 5.2.3.30: 5.2.3.30 A means to override the currently registered train number shall be provided to the newly registering driver. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure TrainNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Driver where
  registeredNumber : Option TrainNumber
  deriving DecidableEq, Repr

structure Input where
  registeredDriver : Driver
  newDriver        : Driver
  override         : Bool
  deriving DecidableEq, Repr

structure Output where
  registeredDriver : Driver
  newDriver        : Driver
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.override = true
  post := fun i o =>
    o.registeredDriver = i.registeredDriver ∧
    o.newDriver.registeredNumber = i.newDriver.registeredNumber ∧
    (o.newDriver.registeredNumber = some { number := 5 } ↔ i.override = true)

example : Spec.pre { registeredDriver := { registeredNumber := some { number := 4 } },
                     newDriver := { registeredNumber := some { number := 5 } },
                     override := true } ∧
          Spec.post { registeredDriver := { registeredNumber := some { number := 4 } },
                      newDriver := { registeredNumber := some { number := 5 } },
                      override := true }
                    { registeredDriver := { registeredNumber := some { number := 4 } },
                      newDriver := { registeredNumber := some { number := 5 } } } := by
  unfold Spec; decide
