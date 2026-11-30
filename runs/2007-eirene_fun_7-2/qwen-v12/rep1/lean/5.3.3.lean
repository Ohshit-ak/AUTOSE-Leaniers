import ContractForge
open ContractForge

-- 5.3.3: 5.3.3 Measures should be taken to reduce the risk of theft of radio equipment. Examples of such measures include physical protection, alarms and access control measures. (I)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  radioEquipment : Nat
  physicalProtection : Nat
  alarms : Nat
  accessControl : Nat
  deriving DecidableEq, Repr

structure Output where
  measuresTaken : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radioEquipment > 5
  post := fun i o => (o.measuresTaken = true ↔
    (i.physicalProtection > 0 ∧
     i.alarms > 0 ∧
     i.accessControl > 0)) ∧
    (o.measuresTaken = false ↔
      (i.physicalProtection = 0 ∧
       i.alarms = 0 ∧
       i.accessControl = 0))

example : Spec.pre { radioEquipment := 6, physicalProtection := 1, alarms := 1, accessControl := 1 } ∧ Spec.post { radioEquipment := 6, physicalProtection := 1, alarms := 1, accessControl := 1 } { measuresTaken := true } := by
  unfold Spec; decide
