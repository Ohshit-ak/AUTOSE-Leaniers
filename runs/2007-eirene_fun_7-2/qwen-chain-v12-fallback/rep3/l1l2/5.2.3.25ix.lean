import ContractForge
open ContractForge

-- 5.2.3.25ix: 5.2.3.25ix Automatic network selection is not suitable for use in areas where there is a risk that the Cab radio will change to a foreign network unpredictably. (I)

-- L0 spec

structure Input where
  cabRadioNetwork : String
  currentNetwork  : String
  deriving DecidableEq, Repr

structure Output where
  selectedNetwork : String
  success         : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabRadioNetwork ≠ i.currentNetwork
  post := fun i o => (o.success = true ↔ i.cabRadioNetwork = i.currentNetwork) ∧
                     (o.success = false → o.selectedNetwork = i.currentNetwork)

example : Spec.pre { cabRadioNetwork := "networkX", currentNetwork := "networkY" } ∧
          Spec.post { cabRadioNetwork := "networkX", currentNetwork := "networkY" }
                    { selectedNetwork := "networkY", success := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { selectedNetwork := x.currentNetwork,
    success := decide (x.cabRadioNetwork = x.currentNetwork) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
