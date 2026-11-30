import ContractForge
open ContractForge

-- 5.2.3.25ix: 5.2.3.25ix Automatic network selection is not suitable for use in areas where there is a risk that the Cab radio will change to a foreign network unpredictably. (I)
-- compiles: True · rejects_bad_example: True · checked: True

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
