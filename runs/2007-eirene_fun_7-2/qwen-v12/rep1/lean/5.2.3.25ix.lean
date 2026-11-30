import ContractForge
open ContractForge

-- 5.2.3.25ix: 5.2.3.25ix Automatic network selection is not suitable for use in areas where there is a risk that the Cab radio will change to a foreign network unpredictably. (I)
-- compiles: True · rejects_bad_example: True · checked: True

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
