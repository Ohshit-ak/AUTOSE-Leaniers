import ContractForge
open ContractForge

-- 7.2.3.1: 7.2.3.1 The radio shall have an on/off switch. Switching the radio on shall initiate the following: (M) transitory lighting of any display, controls or indicator lights; automatic self-testing; if the self-test fails a visible and audible indication shall be provided; connection to a mobile network (see section 3.3); if connection is successful, the name of the network shall be displayed and an audible confirmation of successful connection shall be given; if connection is not successful, an audible and visual indication shall be provided.

-- L0 spec

structure Input where
  displayOn : Bool
  controlsOn : Bool
  indicatorLightsOn : Bool
  deriving DecidableEq, Repr

structure Output where
  displayOn : Bool
  controlsOn : Bool
  indicatorLightsOn : Bool
  networkName : String
  connectionSuccess : Bool
  audibleConfirmation : Bool
  audibleFailure : Bool
  visualFailure : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.displayOn ∨ i.controlsOn ∨ i.indicatorLightsOn
  post := fun i o =>
    (o.displayOn = true ↔ i.displayOn = true) ∧
    (o.controlsOn = true ↔ i.controlsOn = true) ∧
    (o.indicatorLightsOn = true ↔ i.indicatorLightsOn = true) ∧
    (o.connectionSuccess = true ↔
      (o.networkName ≠ "" ∧ o.audibleConfirmation = true)) ∧
    (o.connectionSuccess = false ↔
      (o.audibleFailure = true ∧ o.visualFailure = true))

example : Spec.pre { displayOn := true, controlsOn := false, indicatorLightsOn := false } ∧
          Spec.post { displayOn := true, controlsOn := false, indicatorLightsOn := false }
                     { displayOn := true, controlsOn := false, indicatorLightsOn := false,
                       networkName := "NetworkX", connectionSuccess := true,
                       audibleConfirmation := true, audibleFailure := false, visualFailure := false } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  networkName : String
  audibleConfirmation : Bool
  audibleFailure : Bool
  visualFailure : Bool
  deriving DecidableEq, Repr

def ComputeConnectionContract : Contract Input Mid where
  pre  := fun i => i.displayOn ∨ i.controlsOn ∨ i.indicatorLightsOn
  post := fun i m => 
    (m.networkName = "" ↔ (i.controlsOn ∨ i.indicatorLightsOn = false)) ∧
    (m.audibleConfirmation = true ↔ (i.controlsOn ∨ i.indicatorLightsOn = true))

def FinalizeConnectionContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o =>
    (o.connectionSuccess = true ↔ (m.networkName ≠ "" ∧ m.audibleConfirmation = true)) ∧
    (o.connectionSuccess = false ↔ (m.audibleFailure = true ∧ m.visualFailure = true))
