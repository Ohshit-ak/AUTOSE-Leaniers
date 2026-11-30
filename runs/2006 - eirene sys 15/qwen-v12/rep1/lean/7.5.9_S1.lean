import ContractForge
open ContractForge

-- 7.5.9/S1: Changing the battery shall not result in the loss of data stored in the radio.
-- compiles: True · rejects_bad_example: True · checked: True

structure Battery where
  serialNumber : String
  deriving DecidableEq, Repr

structure Radio where
  serialNumber : String
  storedData   : String
  deriving DecidableEq, Repr

structure Input where
  radio   : Radio
  battery : Battery
  deriving DecidableEq, Repr

structure Output where
  radio   : Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radio.storedData ≠ ""
  post := fun i o => o.radio.storedData = i.radio.storedData

example : Spec.pre { radio := { serialNumber := "12345", storedData := "data123" },
                     battery := { serialNumber := "67890" } } ∧
          Spec.post { radio := { serialNumber := "12345", storedData := "data123" },
                      battery := { serialNumber := "67890" } }
                    { radio := { serialNumber := "12345", storedData := "data123" } } := by
  unfold Spec; decide
