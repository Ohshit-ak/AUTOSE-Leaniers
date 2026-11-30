import ContractForge
open ContractForge

-- 5.4.2/S1: Upon switch on, the Cab radio shall be registered with a mobile network (see section 10.5).
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mobileNetworkRegistered : Bool
  deriving DecidableEq, Repr

structure Output where
  mobileNetworkRegistered : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNetworkRegistered = false
  post := fun i o => o.mobileNetworkRegistered = true

example : Spec.pre { mobileNetworkRegistered := false } ∧
          Spec.post { mobileNetworkRegistered := false }
                    { mobileNetworkRegistered := true } := by
  unfold Spec; decide
