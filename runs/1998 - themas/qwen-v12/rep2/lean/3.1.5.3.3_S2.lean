import ContractForge
open ContractForge

-- 3.1.5.3.3/S2: This request shall include the designation of the heating or cooling unit and a flag to indicate whether that unit is to be turned on or off.
-- compiles: True · rejects_bad_example: True · checked: True

structure HeatingCoolingUnit where
  designation : String
  on          : Bool
  deriving DecidableEq, Repr

structure Input where
  unit : HeatingCoolingUnit
  deriving DecidableEq, Repr

structure Output where
  unit : HeatingCoolingUnit
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.unit.designation ≠ ""
  post := fun i o => o.unit.designation = i.unit.designation ∧
                     o.unit.on = i.unit.on

example : Spec.pre { unit := { designation := "HVAC-123", on := true } } ∧
          Spec.post { unit := { designation := "HVAC-123", on := true } }
                    { unit := { designation := "HVAC-123", on := true } } := by
  unfold Spec; decide
