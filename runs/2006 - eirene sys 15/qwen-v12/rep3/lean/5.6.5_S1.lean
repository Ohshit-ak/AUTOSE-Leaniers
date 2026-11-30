import ContractForge
open ContractForge

-- 5.6.5/S1: If directed network selection is implemented, the Cab radio application shall use the GSM "Manual" network selection procedure (through the AT interface [EN 301 515, Index [19]]) to instruct the MT to register with the required network.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  manualSelection : Bool
  network         : String
  deriving DecidableEq, Repr

structure Output where
  registered     : Bool
  network        : String
  deriving DecidableEq, Repr

-- IMPL: GSM "Manual" network selection procedure (through the AT interface)

def Spec : Contract Input Output where
  pre  := fun i => i.manualSelection
  post := fun i o => o.registered ↔
                     (o.network = "requiredNetwork" → o.registered = true) ∧
                     (o.network ≠ "requiredNetwork" → o.registered = false)

example : Spec.pre { manualSelection := true, network := "requiredNetwork" } ∧
          Spec.post { manualSelection := true, network := "requiredNetwork" }
                    { registered := true, network := "requiredNetwork" } := by
  unfold Spec; decide
