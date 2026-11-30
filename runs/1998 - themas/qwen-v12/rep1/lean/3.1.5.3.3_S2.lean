import ContractForge
open ContractForge

-- 3.1.5.3.3/S2: This request shall include the designation of the heating or cooling unit and a flag to indicate whether that unit is to be turned on or off.
-- compiles: True · rejects_bad_example: True · checked: True

structure HeatingCoolingUnit where
  designation : String
  on          : Bool
  deriving DecidableEq, Repr

structure Input where
  units : List HeatingCoolingUnit
  deriving DecidableEq, Repr

structure Output where
  units : List HeatingCoolingUnit
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.units.length > 0
  post := fun i o => o.units = i.units ∧
                     (o.units.map (fun u => u.on) = i.units.map (fun u => u.on))

example : Spec.pre { units := [{ designation := "X101", on := true },
                                { designation := "X102", on := false }] } ∧
          Spec.post { units := [{ designation := "X101", on := true },
                                { designation := "X102", on := false }] }
                    { units := [{ designation := "X101", on := true },
                                { designation := "X102", on := false }] } := by
  unfold Spec; decide
