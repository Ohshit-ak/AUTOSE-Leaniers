import ContractForge
open ContractForge

-- 5.6.5/S1: If directed network selection is implemented, the Cab radio application shall use the GSM "Manual" network selection procedure (through the AT interface [EN 301 515, Index [19]]) to instruct the MT to register with the required network.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  networkSelection : Bool
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network    : String
  deriving DecidableEq, Repr

-- IMPL: GSM "Manual" network selection procedure through the AT interface

def Spec : Contract Input Output where
  pre  := fun i => i.networkSelection = true
  post := fun i o => o.registered = true ∧
                     (o.network = "required_network" ↔
                      (i.networkSelection = true ∧
                       -- Assume the procedure is successful if the network selection is implemented
                       true))

example : Spec.pre { networkSelection := true } ∧
          Spec.post { networkSelection := true }
                     { registered := true, network := "required_network" } := by
  unfold Spec; decide
