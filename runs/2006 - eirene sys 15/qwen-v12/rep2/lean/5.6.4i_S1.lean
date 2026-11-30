import ContractForge
open ContractForge

-- 5.6.4i/S1: If directed network selection is implemented and voice calls are ongoing at the time when the external device attempts to trigger a network change, an audible and visual indication shall be given to the driver and network change shall be deferred until the call is terminated or until coverage of the current network is lost.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  directedNetworkSelection : Bool
  ongoingVoiceCalls : Bool
  deriving DecidableEq, Repr

structure Output where
  deferred : Bool
  indication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.directedNetworkSelection = true ∧ i.ongoingVoiceCalls = true
  post := fun i o => (o.deferred = true ↔ i.directedNetworkSelection = true ∧ i.ongoingVoiceCalls = true) ∧
                     (o.indication = true ↔ i.directedNetworkSelection = true ∧ i.ongoingVoiceCalls = true) ∧
                     (o.deferred = true → o.indication = true) ∧
                     (o.deferred = false → (i.ongoingVoiceCalls = false ∨ i.directedNetworkSelection = false))

example : Spec.pre { directedNetworkSelection := true, ongoingVoiceCalls := true } ∧
          Spec.post { directedNetworkSelection := true, ongoingVoiceCalls := true }
                     { deferred := true, indication := true } := by
  unfold Spec; decide
