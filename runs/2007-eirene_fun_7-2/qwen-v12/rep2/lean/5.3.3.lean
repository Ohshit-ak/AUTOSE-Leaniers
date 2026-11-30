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
  securityLevel  : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.radioEquipment
  post := fun i o => (o.securityLevel = i.radioEquipment + i.alarms + i.accessControls) ∧
                     (o.securityLevel ≥ 5 → o.alarms > 0 ∧ o.accessControls > 0)

example : Spec.pre { radioEquipment := 5, alarms := 2, accessControls := 3 } ∧
          Spec.post { radioEquipment := 5, alarms := 2, accessControls := 3 }
                    { radioEquipment := 5, alarms := 2, accessControls := 3, securityLevel := 10 } := by
  unfold Spec; decide
