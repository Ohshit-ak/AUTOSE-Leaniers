import ContractForge
open ContractForge

-- 3.2.2.1.1.1/S1: The TCS shall allow the operator to command the flight behavior characteristics inherent to the selected AV. [SSS128] The operator shall have the capability to initiate as well as change, to include as a minimum manual override, flight behaviors by sending the proper control commands to the UAV. [SSS129]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  flightBehavior : String
  controlCommand : String
  manualOverride : Bool
  deriving DecidableEq, Repr

structure Output where
  flightBehavior : String
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.flightBehavior ≠ "" ∧ i.controlCommand ≠ ""
  post := fun i o => (o.accepted = true ↔
    (i.manualOverride = true → i.flightBehavior = o.flightBehavior) ∧
    (i.manualOverride = false → i.controlCommand = o.flightBehavior))

example : Spec.pre { flightBehavior := "descend", controlCommand := "manual", manualOverride := true } ∧
          Spec.post { flightBehavior := "descend", controlCommand := "manual", manualOverride := true }
                    { accepted := true, flightBehavior := "descend" } := by
  unfold Spec; decide
