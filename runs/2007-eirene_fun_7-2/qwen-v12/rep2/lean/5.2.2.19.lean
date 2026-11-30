import ContractForge
open ContractForge

-- 5.2.2.19: 5.2.2.19 If a train-borne recorder is connected to the Cab radio, details of the activation, termination and any failures of the emergency function shall be sent to the train-borne recorder as each event occurs. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Activation where
  time : Nat
  message : String
  deriving DecidableEq, Repr

structure Input where
  connected : Bool
  emergencies : List Activation
  deriving DecidableEq, Repr

structure Output where
  connected : Bool
  emergencies : List Activation
  deriving DecidableEq, Repr

def Activation.in (a : Activation) (as : List Activation) : Bool :=
  ∃ j ∈ as, j.time = a.time ∧ j.message = a.message

def Spec : Contract Input Output where
  pre  := fun i => i.connected
  post := fun i o => o.connected = i.connected ∧
                     (o.emergencies.length = i.emergencies.length ∧
                      ∀ j ∈ i.emergencies, Activation.in j o.emergencies = true)

example : Spec.pre { connected := true, emergencies := [] } ∧
          Spec.post { connected := true, emergencies := [] }
                    { connected := true, emergencies := [] } := by
  unfold Spec; decide
