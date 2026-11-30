import ContractForge
open ContractForge

-- 7.5.9/S1: Changing the battery shall not result in the loss of data stored in the radio.
-- compiles: True · rejects_bad_example: True · checked: True

structure Battery where
  id : Nat
  deriving DecidableEq, Repr

structure Data where
  content : String
  timestamp : Nat
  deriving DecidableEq, Repr

structure Radio where
  data : List Data
  deriving DecidableEq, Repr

structure Input where
  radio : Radio
  oldBatteryId : Nat
  newBatteryId : Nat
  deriving DecidableEq, Repr

structure Output where
  radio : Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.oldBatteryId ≠ i.newBatteryId
  post := fun i o =>
    ∀ d ∈ i.radio.data, d ∈ o.radio.data ∧ d.content = d.content ∧ d.timestamp = d.timestamp

example : Spec.pre { radio := { data := [{ content := "msg1", timestamp := 150 }] },
                     oldBatteryId := 1, newBatteryId := 2 } ∧
          Spec.post { radio := { data := [{ content := "msg1", timestamp := 150 }] },
                      oldBatteryId := 1, newBatteryId := 2 }
                    { radio := { data := [{ content := "msg1", timestamp := 150 }] } } := by
  unfold Spec; decide
