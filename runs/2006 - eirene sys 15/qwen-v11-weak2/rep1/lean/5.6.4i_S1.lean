import ContractForge
open ContractForge

-- 5.6.4i/S1: If directed network selection is implemented and voice calls are ongoing at the time when the external device attempts to trigger a network change, an audible and visual indication shall be given to the driver and network change shall be deferred until the call is terminated or until coverage of the current network is lost.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  directedNetworkSelection : Bool
  ongoingVoiceCall : Bool
  externalDeviceTrigger : Bool
  deriving DecidableEq, Repr

structure Output where
  audibleIndication : Bool
  visualIndication : Bool
  networkChangeDeferred : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.directedNetworkSelection = true ∧ i.ongoingVoiceCall = true ∧ i.externalDeviceTrigger = true
  post := fun i o => (o.audibleIndication = true ∧ o.visualIndication = true ∧ o.networkChangeDeferred = true) ↔
                     (o.audibleIndication = false ∧ o.visualIndication = false ∧ o.networkChangeDeferred = false)

example : Spec.pre { directedNetworkSelection := true, ongoingVoiceCall := true, externalDeviceTrigger := true } ∧ Spec.post { directedNetworkSelection := true, ongoingVoiceCall := true, externalDeviceTrigger := true } { audibleIndication := true, visualIndication := true, networkChangeDeferred := false } := by
  unfold Spec; decide
