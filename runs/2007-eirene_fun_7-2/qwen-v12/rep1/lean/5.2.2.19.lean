import ContractForge
open ContractForge

-- 5.2.2.19: 5.2.2.19 If a train-borne recorder is connected to the Cab radio, details of the activation, termination and any failures of the emergency function shall be sent to the train-borne recorder as each event occurs. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Event where
  activation : Bool
  termination : Bool
  failure    : Bool
  deriving DecidableEq, Repr

structure Input where
  connected : Bool
  emergency : Event
  deriving DecidableEq, Repr

structure Output where
  emergency : Event
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.connected = true
  post := fun i o => i.emergency.activation = o.emergency.activation ∧
                     i.emergency.termination = o.emergency.termination ∧
                     i.emergency.failure = o.emergency.failure

example : Spec.pre { connected := true,
                     emergency := { activation := true, termination := false, failure := false } } ∧
          Spec.post { connected := true,
                      emergency := { activation := true, termination := false, failure := false } }
                    { emergency := { activation := true, termination := false, failure := false } } := by
  unfold Spec; decide
