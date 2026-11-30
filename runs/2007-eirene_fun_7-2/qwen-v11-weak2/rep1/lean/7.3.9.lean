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
  post := fun i o => o.newRadio.battery = i.newBattery ∧
                     o.newRadio.data = i.oldRadio.data

example : Spec.pre { oldRadio := { battery := { data := "stored data" }, data := "stored data" },
                     newBattery := { data := "new battery data" } } ∧
          Spec.post { oldRadio := { battery := { data := "stored data" }, data := "stored data" },
                      newBattery := { data := "new battery data" } }
                    { newRadio := { battery := { data := "new battery data" }, data := "stored data" } } := by
  unfold Spec; decide
