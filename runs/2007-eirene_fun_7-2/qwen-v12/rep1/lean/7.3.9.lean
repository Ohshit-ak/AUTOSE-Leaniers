import ContractForge
open ContractForge

-- 7.3.9: 7.3.9 It shall be possible to change the battery without losing data stored in the radio. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Battery where
  data : String
  deriving DecidableEq, Repr

structure Radio where
  battery : Battery
  data    : String
  deriving DecidableEq, Repr

structure Input where
  oldRadio : Radio
  newBattery : Battery
  deriving DecidableEq, Repr

structure Output where
  newRadio : Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.newRadio.data = i.oldRadio.data ∧
                     o.newRadio.battery = i.newBattery

example : Spec.pre { oldRadio := { battery := { data := "storedData" }, data := "storedData" },
                     newBattery := { data := "storedData" } } ∧
          Spec.post { oldRadio := { battery := { data := "storedData" }, data := "storedData" },
                      newBattery := { data := "storedData" } }
                    { newRadio := { battery := { data := "storedData" }, data := "storedData" } } := by
  unfold Spec; decide
