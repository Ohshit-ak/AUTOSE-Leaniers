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
  succeeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.train.currentDriverIndex < i.train.drivers.length
  post := fun i o => (o.succeeded = true ↔
    ∃ d ∈ i.train.drivers, d.id = i.newDriverId ∧
    o.train = i.train.update (fun t => { drivers := t.drivers.set i.train.currentDriverIndex d }) ∧
    o.train.currentDriverIndex = i.train.currentDriverIndex + 1)

example : Spec.pre { train := { number := 1, drivers := [{ id := 1, name := "Driver1" }, { id := 2, name := "Driver2" }],
                               currentDriverIndex := 0 },
                     newDriverId := 2 } ∧
          Spec.post { train := { number := 1, drivers := [{ id := 1, name := "Driver1" }, { id := 2, name := "Driver2" }],
                                currentDriverIndex := 0 },
                      newDriverId := 2 }
                    { train := { number := 1, drivers := [{ id := 1, name := "Driver1" }, { id := 2, name := "Driver2" }],
                                 currentDriverIndex := 1 },
                      succeeded := true } := by
  unfold Spec; decide
