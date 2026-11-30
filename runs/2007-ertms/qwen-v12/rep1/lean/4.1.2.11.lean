import ContractForge
open ContractForge

-- 4.1.2.11: Stored train data shall be offered to the driver to be confirmed when Data Entry starts.
-- compiles: True · rejects_bad_example: True · checked: True

structure Train where
  id : Nat
  destination : String
  schedule : String
  deriving DecidableEq, Repr

structure DriverData where
  train : Train
  confirmed : Bool
  deriving DecidableEq, Repr

structure Input where
  trains : List Train
  deriving DecidableEq, Repr

structure Output where
  driverData : DriverData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trains.Nodup
  post := fun i o => o.driverData.train ∈ i.trains ∧
                     o.driverData.confirmed = false

example : Spec.pre { trains := [{ id := 1, destination := "New York", schedule := "10:00" },
                                 { id := 2, destination := "Chicago", schedule := "12:30" }] } ∧
          Spec.post { trains := [{ id := 1, destination := "New York", schedule := "10:00" },
                                  { id := 2, destination := "Chicago", schedule := "12:30" }] }
                    { driverData := { train := { id := 1, destination := "New York", schedule := "10:00" },
                                      confirmed := false } } := by
  unfold Spec; decide
