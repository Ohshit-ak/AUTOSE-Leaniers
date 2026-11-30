import ContractForge
open ContractForge

-- 7.5.9/S1: Changing the battery shall not result in the loss of data stored in the radio.
-- compiles: True · rejects_bad_example: True · checked: True

structure Battery where
  serialNumber : String
  deriving DecidableEq, Repr

structure Radio where
  data : List String
  deriving DecidableEq, Repr

structure Input where
  oldBattery : Battery
  newBattery : Battery
  radioData  : List String
  deriving DecidableEq, Repr

structure Output where
  radioData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.radioData = i.radioData

example : Spec.pre { oldBattery := { serialNumber := "B123" },
                     newBattery := { serialNumber := "B456" },
                     radioData := ["config", "settings", "logs"] } ∧
          Spec.post { oldBattery := { serialNumber := "B123" },
                      newBattery := { serialNumber := "B456" },
                      radioData := ["config", "settings", "logs"] }
                    { radioData := ["config", "settings", "logs"] } := by
  unfold Spec; decide
