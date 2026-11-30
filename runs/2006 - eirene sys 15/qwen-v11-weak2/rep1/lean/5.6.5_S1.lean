import ContractForge
open ContractForge

-- 5.6.5/S1: If directed network selection is implemented, the Cab radio application shall use the GSM "Manual" network selection procedure (through the AT interface [EN 301 515, Index [19]]) to instruct the MT to register with the required network.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  networkSelection : Bool
  requiredNetwork  : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network    : String
  deriving DecidableEq, Repr

-- IMPL: EN 301 515, Index [19] - GSM "Manual" network selection procedure

def Spec : Contract Input Output where
  pre  := fun i => i.networkSelection
  post := fun i o => o.registered ↔
    (o.network = i.requiredNetwork ∧ o.registered = true)

example : Spec.pre { networkSelection := true, requiredNetwork := "required_network" } ∧
          Spec.post { networkSelection := true, requiredNetwork := "required_network" }
                    { registered := true, network := "required_network" } := by
  unfold Spec; decide
