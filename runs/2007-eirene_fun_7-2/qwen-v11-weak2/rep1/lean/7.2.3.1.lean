import ContractForge
open ContractForge

-- 7.2.3.1: 7.2.3.1 The radio shall have an on/off switch. Switching the radio on shall initiate the following: (M) transitory lighting of any display, controls or indicator lights; automatic self-testing; if the self-test fails a visible and audible indication shall be provided; connection to a mobile network (see section 3.3); if connection is successful, the name of the network shall be displayed and an audible confirmation of successful connection shall be given; if connection is not successful, an audible and visual indication shall be provided.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  displayOn : Bool
  controlsOn : Bool
  indicatorLightsOn : Bool
  selfTestPassed : Bool
  networkName : String
  mobileNetworkConnected : Bool
  deriving DecidableEq, Repr

structure Output where
  displayOn : Bool
  controlsOn : Bool
  indicatorLightsOn : Bool
  selfTestPassed : Bool
  networkName : String
  mobileNetworkConnected : Bool
  audibleConfirmation : Bool
  visualIndication : Bool
  audibleFailure : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.displayOn = true ∨ i.controlsOn = true ∨ i.indicatorLightsOn = true
  post := fun i o => (o.displayOn = true ↔ i.displayOn = true) ∧
                     (o.controlsOn = true ↔ i.controlsOn = true) ∧
                     (o.indicatorLightsOn = true ↔ i.indicatorLightsOn = true) ∧
                     (o.selfTestPassed = true ↔ i.selfTestPassed = true) ∧
                     (o.networkName = i.networkName ↔ i.mobileNetworkConnected = true) ∧
                     (o.mobileNetworkConnected = true ↔ i.mobileNetworkConnected = true) ∧
                     (o.audibleConfirmation = true ↔ i.mobileNetworkConnected = true) ∧
                     (o.visualIndication = true ↔ i.mobileNetworkConnected = false) ∧
                     (o.audibleFailure = true ↔ i.mobileNetworkConnected = false)

example : Spec.pre { displayOn := true, controlsOn := false, indicatorLightsOn := false,
                     selfTestPassed := true, networkName := "NetworkX", mobileNetworkConnected := false } ∧
          Spec.post { displayOn := true, controlsOn := false, indicatorLightsOn := false,
                      selfTestPassed := true, networkName := "NetworkX", mobileNetworkConnected := false,
                      audibleConfirmation := false, visualIndication := true, audibleFailure := true } := by
  unfold Spec; decide
