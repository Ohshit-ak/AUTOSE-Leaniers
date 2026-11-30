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
    (i.currentNetwork ≠ "foreign" ∧ i.externalDevice = "networkSelection")) ∧
    (o.networkSelected = false → o.newNetwork = i.currentNetwork) ∧
    (o.networkSelected = true → o.newNetwork ≠ i.currentNetwork)

example : Spec.pre { currentNetwork := "local", externalDevice := "networkSelection" } ∧ Spec.post { currentNetwork := "local", externalDevice := "networkSelection" } { networkSelected := true, newNetwork := "foreign" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  networkSelected : Bool
  newNetwork      : String
  deriving DecidableEq, Repr

def ComputeSelectionContract : Contract Input Mid where
  pre  := fun i => i.currentNetwork ≠ "" ∧ i.externalDevice ≠ ""
  post := fun i m => m.networkSelected = true ↔
    (i.currentNetwork ≠ "foreign" ∧ i.externalDevice = "networkSelection")

def ApplySelectionContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.networkSelected = false → o.newNetwork = m.newNetwork) ∧
                     (m.networkSelected = true → o.newNetwork ≠ m.newNetwork) ∧
                     (m.networkSelected = false → o.networkSelected = false) ∧
                     (m.networkSelected = true → o.networkSelected = true)
