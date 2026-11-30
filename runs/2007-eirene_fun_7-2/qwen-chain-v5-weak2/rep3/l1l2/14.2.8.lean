import ContractForge
open ContractForge

-- 14.2.8: 14.2.8 Operational radios used for shunting shall be able to be switched between the following two operating modes by a maintenance function: (M) Mode 1: the member is required to continuously press the link assurance signal button in order to transmit the link assurance signal; Mode 2: the member is required to switch on the link assurance signal and then periodically press a button in order to transmit the link assurance signal (failure to do so shall result in the deactivation of the link assurance signal after a predefined period has elapsed).

-- L0 spec

structure Input where
  mode : String
  linkAssuranceSignal : Bool
  buttonPressed : Bool
  linkAssuranceSignalDeactivated : Bool
  predefinedPeriodElapsed : Bool
  deriving DecidableEq, Repr

structure Output where
  linkAssuranceSignal : Bool
  linkAssuranceSignalDeactivated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mode ∈ ["M", "2"] ∧ i.linkAssuranceSignalDeactivated = false
  post := fun i o =>
    (i.mode = "M" → o.linkAssuranceSignal = true ∧ o.linkAssuranceSignalDeactivated = false) ∧
    (i.mode = "2" →
      (i.linkAssuranceSignal = true ∧ i.buttonPressed = true → o.linkAssuranceSignal = true ∧ o.linkAssuranceSignalDeactivated = false) ∧
      (i.linkAssuranceSignal = true ∧ i.buttonPressed = false → o.linkAssuranceSignal = false ∧ o.linkAssuranceSignalDeactivated = true))

example : Spec.pre { mode := "2", linkAssuranceSignal := true, buttonPressed := false, linkAssuranceSignalDeactivated := false, predefinedPeriodElapsed := false } ∧
          Spec.post { mode := "2", linkAssuranceSignal := true, buttonPressed := false, linkAssuranceSignalDeactivated := false, predefinedPeriodElapsed := false }
                    { linkAssuranceSignal := false, linkAssuranceSignalDeactivated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { linkAssuranceSignal := if x.mode = "M" then true else false,
    linkAssuranceSignalDeactivated := if x.mode = "M" then false else true }
