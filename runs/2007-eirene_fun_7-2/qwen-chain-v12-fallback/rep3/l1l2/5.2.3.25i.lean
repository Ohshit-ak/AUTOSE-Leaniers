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

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { networkSelected := decide ((x.currentNetwork ≠ "foreign" ∧ x.externalDevice = "networkSelection")),
    newNetwork := if (x.currentNetwork ≠ "foreign" ∧ x.externalDevice = "networkSelection") then "foreign" else x.currentNetwork }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
