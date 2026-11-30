import ContractForge
open ContractForge

-- 4.1.2.14b: The change of driver identification during a journey or a Train Running Number shall be possible
-- compiles: True · rejects_bad_example: True · checked: True

structure Driver where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Journey where
  trainNumber : Nat
  drivers : List Driver
  currentDriverId : Nat
  deriving DecidableEq, Repr

structure Input where
  trainNumber : Nat
  currentDriverId : Nat
  newDriverId : Nat
  drivers : List Driver
  deriving DecidableEq, Repr

structure Output where
  trainNumber : Nat
  currentDriverId : Nat
  newDriverId : Nat
  drivers : List Driver
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ 0 ∧ 0 < i.currentDriverId ∧ 0 < i.newDriverId
  post := fun i o => o.trainNumber = i.trainNumber ∧
                     o.currentDriverId = i.newDriverId ∧
                     o.newDriverId = i.newDriverId ∧
                     (∃ d ∈ o.drivers, d.id = i.newDriverId) ∧
                     (∀ d ∈ i.drivers, d.id = i.currentDriverId → d.id = i.currentDriverId)

example : Spec.pre { trainNumber := 1234, currentDriverId := 2, newDriverId := 2, drivers := [{ id := 1, name := "Driver1" }, { id := 2, name := "Driver2" }] } ∧ Spec.post { trainNumber := 1234, currentDriverId := 2, newDriverId := 2, drivers := [{ id := 1, name := "Driver1" }, { id := 2, name := "Driver2" }] } { trainNumber := 1234, currentDriverId := 2, newDriverId := 2, drivers := [{ id := 1, name := "Driver1" }, { id := 2, name := "Driver2" }] } := by
  unfold Spec; decide
