import ContractForge
open ContractForge

-- 5.3.3: 5.3.3 Measures should be taken to reduce the risk of theft of radio equipment. Examples of such measures include physical protection, alarms and access control measures. (I)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  radioEquipment : Nat
  alarms         : Nat
  accessControls : Nat
  deriving DecidableEq, Repr

structure Output where
  radioEquipment : Nat
  alarms         : Nat
  accessControls : Nat
  measuresTaken  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 5 < i.radioEquipment
  post := fun i o => (o.measuresTaken = true ↔
    (i.alarms > 0 ∨ i.accessControls > 0))

example : Spec.pre { radioEquipment := 6, alarms := 2, accessControls := 1 } ∧
          Spec.post { radioEquipment := 6, alarms := 2, accessControls := 1 }
                    { radioEquipment := 6, alarms := 2, accessControls := 1, measuresTaken := true } := by
  unfold Spec; decide
