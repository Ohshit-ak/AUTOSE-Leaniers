import ContractForge
open ContractForge

-- 14.2.8: 14.2.8 Operational radios used for shunting shall be able to be switched between the following two operating modes by a maintenance function: (M) Mode 1: the member is required to continuously press the link assurance signal button in order to transmit the link assurance signal; Mode 2: the member is required to switch on the link assurance signal and then periodically press a button in order to transmit the link assurance signal (failure to do so shall result in the deactivation of the link assurance signal after a predefined period has elapsed).

-- L0 spec

structure Input where
  memberID : Nat
  linkAssuranceSignal : Bool
  linkAssuranceSignalButtonPressed : Nat
  linkAssuranceSignalButtonPeriod : Nat
  mode : Nat
  deriving DecidableEq, Repr

structure Output where
  linkAssuranceSignal : Bool
  linkAssuranceSignalDeactivated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 1 ≤ i.mode ∧ i.mode ≤ 2
  post := fun i o => 
    (o.linkAssuranceSignal = i.linkAssuranceSignal ∧
     o.linkAssuranceSignalDeactivated = false ↔ i.mode = 1) ∧
    (o.linkAssuranceSignal = i.linkAssuranceSignal ∧
     o.linkAssuranceSignalDeactivated = true ↔ i.mode = 2 ∧
     i.linkAssuranceSignalButtonPeriod > 0 ∧
     i.linkAssuranceSignalButtonPressed < i.linkAssuranceSignalButtonPeriod)

example : Spec.pre { memberID := 1, linkAssuranceSignal := true, 
                     linkAssuranceSignalButtonPressed := 5, 
                     linkAssuranceSignalButtonPeriod := 10, 
                     mode := 2 } ∧
          Spec.post { memberID := 1, linkAssuranceSignal := true, 
                      linkAssuranceSignalButtonPressed := 5, 
                      linkAssuranceSignalButtonPeriod := 10, 
                      mode := 2 }
                    { linkAssuranceSignal := true, linkAssuranceSignalDeactivated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { linkAssuranceSignal := x.linkAssuranceSignal,
    linkAssuranceSignalDeactivated := decide (x.mode = 2 ∧ x.linkAssuranceSignalButtonPeriod > 0 ∧ x.linkAssuranceSignalButtonPressed < x.linkAssuranceSignalButtonPeriod) }
