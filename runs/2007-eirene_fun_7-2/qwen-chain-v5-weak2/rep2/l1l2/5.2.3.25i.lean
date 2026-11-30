import ContractForge
open ContractForge

-- 5.2.3.25i: 5.2.3.25i Manual network selection is suitable for crossing international borders. (I) Directed network selection 5.2.3.25iv If directed network selection is implemented, input from the external device(s) shall initiate the network change regardless of the identity of the current network and how it was selected. (M) 5.2.3.25ix Automatic network selection is not suitable for use in areas where there is a risk that the Cab radio will change to a foreign network unpredictably. (I)

-- L0 spec

structure Input where
  currentNetwork : String
  externalDevice : String
  deriving DecidableEq, Repr

structure Output where
  networkSelected : Bool
  newNetwork      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentNetwork ≠ "" ∧ i.externalDevice ≠ ""
  post := fun i o => (o.networkSelected = true ↔
    (i.currentNetwork = "foreign" ∧ i.externalDevice = "dirSelect" → o.newNetwork = "domestic") ∧
    (i.currentNetwork ≠ "foreign" ∨ i.externalDevice ≠ "dirSelect" → o.newNetwork = i.currentNetwork)) ∧
    (o.networkSelected = false → o.newNetwork = i.currentNetwork)

example : Spec.pre { currentNetwork := "domestic", externalDevice := "device1" } ∧ Spec.post { currentNetwork := "domestic", externalDevice := "device1" } { networkSelected := true, newNetwork := "domestic" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  newNetwork : String
  deriving DecidableEq, Repr

def ComputeNewNetworkContract : Contract Input Mid where
  pre  := fun i => i.currentNetwork ≠ "" ∧ i.externalDevice ≠ ""
  post := fun i m => m.newNetwork = 
    if i.currentNetwork = "foreign" ∧ i.externalDevice = "dirSelect" then "domestic"
    else i.currentNetwork

def DecideNetworkSelectionContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.networkSelected = true ↔ m.newNetwork = "domestic" ∧
                     o.newNetwork = m.newNetwork
