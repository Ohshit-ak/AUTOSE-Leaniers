import ContractForge
open ContractForge

-- 11.2.1.2: 11.2.1.2 The primary usage of functional addressing will be for controllers to establish communications with train drivers by making use of the train number. The train number will vary between journeys although EIRENE equipment in the cab is unlikely to change. (I)
-- compiles: True · rejects_bad_example: True · checked: True

structure TrainNumber where
  value : Nat
  deriving DecidableEq, Repr

structure Input where
  trainNumber : TrainNumber
  cabEquipment : Nat
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber.value ≠ 0
  post := fun i o => (o.success = true ↔
    i.trainNumber.value = i.cabEquipment) ∧
    (o.success = false → o.message = "Train number does not match cab equipment")

example : Spec.pre { trainNumber := { value := 123 }, cabEquipment := 123 } ∧
          Spec.post { trainNumber := { value := 123 }, cabEquipment := 123 }
                    { success := true, message := "" } := by
  unfold Spec; decide
