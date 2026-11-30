import ContractForge
open ContractForge

-- 7.5.9/S1: Changing the battery shall not result in the loss of data stored in the radio.
-- compiles: True · rejects_bad_example: True · checked: True

structure Battery where
  id : Nat
  deriving DecidableEq, Repr

structure Radio where
  data : String
  battery : Option Battery
  deriving DecidableEq, Repr

structure Input where
  radio : Radio
  deriving DecidableEq, Repr

structure Output where
  radio : Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radio.battery ≠ none
  post := fun i o => o.radio.data = i.radio.data ∧
                     o.radio.battery = i.radio.battery

example : Spec.pre { radio := { data := "config", battery := some { id := 1 } } } ∧
          Spec.post { radio := { data := "config", battery := some { id := 1 } } }
                    { radio := { data := "config", battery := some { id := 1 } } } := by
  unfold Spec; decide
