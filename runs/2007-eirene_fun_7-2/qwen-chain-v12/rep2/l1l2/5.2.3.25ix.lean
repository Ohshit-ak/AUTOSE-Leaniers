import ContractForge
open ContractForge

-- 5.2.3.25ix: 5.2.3.25ix Automatic network selection is not suitable for use in areas where there is a risk that the Cab radio will change to a foreign network unpredictably. (I)

-- L0 spec

structure Input where
  cabRadioNetwork : String
  nearbyNetworks  : List String
  deriving DecidableEq, Repr

structure Output where
  selectedNetwork : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabRadioNetwork ≠ "" ∧ i.nearbyNetworks.Nodup
  post := fun i o => (o.selectedNetwork = i.cabRadioNetwork ↔
    ¬(i.nearbyNetworks.contains i.cabRadioNetwork)) ∧
                     (o.selectedNetwork = i.nearbyNetworks.headD "" ↔
    i.nearbyNetworks.contains i.cabRadioNetwork)

example : Spec.pre { cabRadioNetwork := "networkA", nearbyNetworks := ["networkB", "networkC"] } ∧ Spec.post { cabRadioNetwork := "networkA", nearbyNetworks := ["networkB", "networkC"] } { selectedNetwork := "networkA" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { selectedNetwork := if ¬(x.nearbyNetworks.contains x.cabRadioNetwork) then x.cabRadioNetwork else x.nearbyNetworks.headD "" }
