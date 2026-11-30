import ContractForge
open ContractForge

-- 7.2.3.1: 7.2.3.1 The radio shall have an on/off switch. Switching the radio on shall initiate the following: (M) transitory lighting of any display, controls or indicator lights; automatic self-testing; if the self-test fails a visible and audible indication shall be provided; connection to a mobile network (see section 3.3); if connection is successful, the name of the network shall be displayed and an audible confirmation of successful connection shall be given; if connection is not successful, an audible and visual indication shall be provided.

-- L0 spec

structure Input where
  displayOn : Bool
  controlsOn : Bool
  indicatorLightsOn : Bool
  selfTestPassed : Bool
  mobileNetworkConnected : Bool
  networkName : String
  audibleConfirmation : Bool
  visualIndication : Bool
  audibleFailureIndication : Bool
  deriving DecidableEq, Repr

structure Output where
  displayOn : Bool
  controlsOn : Bool
  indicatorLightsOn : Bool
  selfTestPassed : Bool
  mobileNetworkConnected : Bool
  networkName : String
  audibleConfirmation : Bool
  visualIndication : Bool
  audibleFailureIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.displayOn ∨ i.controlsOn ∨ i.indicatorLightsOn
  post := fun i o =>
    (o.displayOn = true ↔ i.displayOn = true) ∧
    (o.controlsOn = true ↔ i.controlsOn = true) ∧
    (o.indicatorLightsOn = true ↔ i.indicatorLightsOn = true) ∧
    (o.selfTestPassed = true ↔ i.selfTestPassed = true) ∧
    (o.mobileNetworkConnected = true ↔ i.mobileNetworkConnected = true) ∧
    (o.networkName = i.networkName ↔ i.mobileNetworkConnected = true) ∧
    (o.audibleConfirmation = true ↔ i.mobileNetworkConnected = true) ∧
    (o.visualIndication = true ↔ i.selfTestPassed = false) ∧
    (o.audibleFailureIndication = true ↔ i.selfTestPassed = false ∧ i.mobileNetworkConnected = false)

example : Spec.pre { displayOn := true, controlsOn := false, indicatorLightsOn := false,
                     selfTestPassed := true, mobileNetworkConnected := true,
                     networkName := "Net1", audibleConfirmation := true,
                     visualIndication := false, audibleFailureIndication := false } ∧
          Spec.post { displayOn := true, controlsOn := false, indicatorLightsOn := false,
                      selfTestPassed := true, mobileNetworkConnected := true,
                      networkName := "Net1", audibleConfirmation := true,
                      visualIndication := false, audibleFailureIndication := false }
                    { displayOn := true, controlsOn := false, indicatorLightsOn := false,
                      selfTestPassed := true, mobileNetworkConnected := true,
                      networkName := "Net1", audibleConfirmation := true,
                      visualIndication := false, audibleFailureIndication := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { displayOn := decide (x.displayOn = true),
    controlsOn := decide (x.controlsOn = true),
    indicatorLightsOn := decide (x.indicatorLightsOn = true),
    selfTestPassed := decide (x.selfTestPassed = true),
    mobileNetworkConnected := decide (x.mobileNetworkConnected = true),
    networkName := if x.mobileNetworkConnected = true then x.networkName else "",
    audibleConfirmation := decide (x.mobileNetworkConnected = true),
    visualIndication := decide (x.selfTestPassed = false),
    audibleFailureIndication := decide (x.selfTestPassed = false ∧ x.mobileNetworkConnected = false) }
