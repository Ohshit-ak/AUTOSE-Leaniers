import ContractForge
open ContractForge

-- 4.1.2.14b: The change of driver identification during a journey or a Train Running Number shall be possible
-- compiles: False · rejects_bad_example: None · checked: False

structure Driver where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Train where
  number : Nat
  drivers : List Driver
  currentDriverIndex : Nat
  deriving DecidableEq, Repr

structure Input where
  train : Train
  newDriverId : Nat
  deriving DecidableEq, Repr

structure Output where
  train : Train
  newDriverId : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.train.currentDriverIndex < i.train.drivers.length
  post := fun i o => o.train.currentDriverIndex + 1 = i.train.currentDriverIndex ∧
                     o.train.drivers[o.train.currentDriverIndex].id = i.newDriverId ∧
                     o.train.number = i.train.number ∧
                     o.train.drivers = i.train.drivers

example : Spec.pre { train := { number := 123, drivers := [{ id := 1, name := "Driver1" }, { id := 2, name := "Driver2" }], currentDriverIndex := 0 },
                     newDriverId := 2 } ∧
          Spec.post { train := { number := 123, drivers := [{ id := 1, name := "Driver1" }, { id := 2, name := "Driver2" }], currentDriverIndex := 0 },
                      newDriverId := 2 }
                    { train := { number := 123, drivers := [{ id := 1, name := "Driver1" }, { id := 2, name := "Driver2" }], currentDriverIndex := 1 },
                      newDriverId := 2 } := by
  unfold Spec; decide
