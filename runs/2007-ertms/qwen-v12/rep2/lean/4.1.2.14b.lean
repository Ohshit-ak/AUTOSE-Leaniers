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
  currentDriver : Option Driver
  deriving DecidableEq, Repr

structure Input where
  trainNumber : Nat
  newDriverId : Nat
  currentDriverId : Nat
  deriving DecidableEq, Repr

structure Output where
  train : Train
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ 0 ∧ i.newDriverId ≠ 0 ∧ i.currentDriverId ≠ 0
  post := fun i o =>
    (o.success = true ↔
      ∃ d ∈ i.train.drivers, d.id = i.newDriverId ∧
      o.train = { trainNumber := i.trainNumber,
                  drivers := i.train.drivers,
                  currentDriver := i.train.currentDriver.getD (fun d => d.id = i.currentDriverId) } ∧
      o.train.currentDriver = some (d with id := i.newDriverId)) ∧
    (o.success = false →
      o.train = { trainNumber := i.trainNumber,
                  drivers := i.train.drivers,
                  currentDriver := i.train.currentDriver })

example : Spec.pre { trainNumber := 123, newDriverId := 4, currentDriverId := 2 } ∧
          Spec.post { trainNumber := 123, newDriverId := 4, currentDriverId := 2 }
                    { train := { trainNumber := 123, drivers := [{ id := 1, name := "Driver1" },
                                                                  { id := 2, name := "Driver2" },
                                                                  { id := 3, name := "Driver3" },
                                                                  { id := 4, name := "Driver4" }],
                                 currentDriver := some { id := 2, name := "Driver2" } },
                                success := true } := by
  unfold Spec; decide
