import ContractForge
open ContractForge

-- 3.2.2.1.1.1/S1: The TCS shall allow the operator to command the flight behavior characteristics inherent to the selected AV. [SSS128] The operator shall have the capability to initiate as well as change, to include as a minimum manual override, flight behaviors by sending the proper control commands to the UAV. [SSS129]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  flightBehavior : String
  overrideMode   : Bool
  command       : String
  deriving DecidableEq, Repr

structure Output where
  flightBehavior : String
  overrideMode   : Bool
  success        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command ≠ ""
  post := fun i o => (o.success = true ↔
    (i.overrideMode = true → o.flightBehavior = i.command) ∧
    (i.overrideMode = false → o.flightBehavior = i.flightBehavior)) ∧
    (o.success = false ↔
      i.overrideMode = false ∧ i.flightBehavior ≠ i.command)

example : Spec.pre { flightBehavior := "hover", overrideMode := true, command := "land" } ∧ Spec.post { flightBehavior := "hover", overrideMode := true, command := "land" } { flightBehavior := "land", overrideMode := true, success := true } := by
  unfold Spec; decide
