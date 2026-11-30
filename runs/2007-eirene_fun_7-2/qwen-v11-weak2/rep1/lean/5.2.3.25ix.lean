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
  pre  := fun i => i.cabRadioNetwork ≠ "" ∧ i.nearbyNetworks.Nodup
  post := fun i o => (o.selectedNetwork = i.cabRadioNetwork ↔
    ¬(i.nearbyNetworks.contains i.cabRadioNetwork)) ∧
                     (o.selectedNetwork = i.nearbyNetworks.headD "default" ↔
    i.nearbyNetworks.contains i.cabRadioNetwork) ∧
                     (o.selectedNetwork = "foreignNetwork" →
    i.nearbyNetworks.contains "foreignNetwork" ∧
    i.nearbyNetworks.count "foreignNetwork" = 1)

example : Spec.pre { cabRadioNetwork := "localNetwork", nearbyNetworks := ["foreignNetwork", "localNetwork"] } ∧ Spec.post { cabRadioNetwork := "localNetwork", nearbyNetworks := ["foreignNetwork", "localNetwork"] } { selectedNetwork := "foreignNetwork" } := by
  unfold Spec; decide
