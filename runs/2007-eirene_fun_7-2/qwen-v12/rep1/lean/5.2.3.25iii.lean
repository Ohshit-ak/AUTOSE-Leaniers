import ContractForge
open ContractForge

-- 5.2.3.25iii: 5.2.3.25iii If directed network selection is implemented and voice calls are ongoing at the time when the external device attempts to trigger a network change, an audible and visual indication shall be given to the driver and network change shall be deferred until the call is terminated or until coverage of the current network is lost. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  directedNetworkSelection : Bool
  ongoingCalls : Nat
  deriving DecidableEq, Repr

structure Output where
  audibleIndication : Bool
  visualIndication : Bool
  networkChangeDeferred : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.directedNetworkSelection = true ∧ i.ongoingCalls > 0
  post := fun i o => (o.audibleIndication = true ∧ o.visualIndication = true) ↔
                     i.directedNetworkSelection = true ∧ i.ongoingCalls > 0 ∧
                     (o.networkChangeDeferred = true ↔
                      (i.ongoingCalls = 0 ∨ i.directedNetworkSelection = false))

example : Spec.pre { directedNetworkSelection := true, ongoingCalls := 5 } ∧ Spec.post { directedNetworkSelection := true, ongoingCalls := 5 } { audibleIndication := true, visualIndication := true, networkChangeDeferred := false } := by
  unfold Spec; decide
