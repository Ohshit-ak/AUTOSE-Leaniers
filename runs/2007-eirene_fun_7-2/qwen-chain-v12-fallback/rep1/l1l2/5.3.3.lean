import ContractForge
open ContractForge

-- 5.3.3: 5.3.3 Measures should be taken to reduce the risk of theft of radio equipment. Examples of such measures include physical protection, alarms and access control measures. (I)

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { measuresTaken := decide (x.physicalProtection > 0 ∧ x.alarms > 0 ∧ x.accessControl > 0) }
