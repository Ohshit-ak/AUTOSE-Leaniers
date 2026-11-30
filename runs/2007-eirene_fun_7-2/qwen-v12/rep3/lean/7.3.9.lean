import ContractForge
open ContractForge

-- 7.3.9: 7.3.9 It shall be possible to change the battery without losing data stored in the radio. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Battery where
  model : String
  deriving DecidableEq, Repr

structure Radio where
  battery : Battery
  data    : List String
  deriving DecidableEq, Repr

structure Input where
  radio : Radio
  deriving DecidableEq, Repr

structure Output where
  radio : Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.radio.battery = i.radio.battery ∧
                     o.radio.data = i.radio.data

example : Spec.pre { radio := { battery := { model := "A1" }, data := ["freq1", "freq2"] } } ∧
          Spec.post { radio := { battery := { model := "A1" }, data := ["freq1", "freq2"] } }
                    { radio := { battery := { model := "A1" }, data := ["freq1", "freq2"] } } := by
  unfold Spec; decide
