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
  pre  := fun i => i.cabRadioNetwork ≠ "" ∧ i.nearbyNetworks.Nodup ∧
                 ¬(i.nearbyNetworks.contains i.cabRadioNetwork)
  post := fun i o => o.selectedNetwork = i.cabRadioNetwork ∧
                     (i.nearbyNetworks.contains o.selectedNetwork →
                      o.selectedNetwork = i.cabRadioNetwork) ∧
                     (¬(i.nearbyNetworks.contains o.selectedNetwork) →
                      o.selectedNetwork = i.cabRadioNetwork) ∧
                     (o.selectedNetwork = i.cabRadioNetwork ↔
                      ¬(i.nearbyNetworks.contains i.cabRadioNetwork))

example : Spec.pre { cabRadioNetwork := "network1", nearbyNetworks := ["network2", "network3"] } ∧
          Spec.post { cabRadioNetwork := "network1", nearbyNetworks := ["network2", "network3"] }
                    { selectedNetwork := "network1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { selectedNetwork := x.cabRadioNetwork }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
