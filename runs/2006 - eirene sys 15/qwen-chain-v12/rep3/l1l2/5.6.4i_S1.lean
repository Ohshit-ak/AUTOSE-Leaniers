import ContractForge
open ContractForge

-- 5.6.4i/S1: If directed network selection is implemented and voice calls are ongoing at the time when the external device attempts to trigger a network change, an audible and visual indication shall be given to the driver and network change shall be deferred until the call is terminated or until coverage of the current network is lost.

-- L0 spec

structure Input where
  ongoingCall : Bool
  networkChangeAttempt : Bool
  deriving DecidableEq, Repr

structure Output where
  indicationGiven : Bool
  networkChanged : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ongoingCall ∧ i.networkChangeAttempt
  post := fun i o => (o.indicationGiven = true ↔ i.ongoingCall) ∧
                     (o.networkChanged = false ↔ i.ongoingCall) ∧
                     (o.networkChanged ↔ ¬i.ongoingCall ∧ i.networkChangeAttempt) ∧
                     (o.indicationGiven = true → o.networkChanged = false)

example : Spec.pre { ongoingCall := true, networkChangeAttempt := true } ∧
          Spec.post { ongoingCall := true, networkChangeAttempt := true }
                    { indicationGiven := true, networkChanged := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { indicationGiven := decide (x.ongoingCall),
    networkChanged := decide (¬ (x.ongoingCall)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
