import ContractForge
open ContractForge

-- 5.6.3/S1: A means of directed network selection should be provided to ensure that the MS registers with the required network.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  networkSelection : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.networkSelection ≠ ""
  post := fun i o => o.registered = true ↔
    (o.network = i.networkSelection)

example : Spec.pre { networkSelection := "network123" } ∧
          Spec.post { networkSelection := "network123" }
                    { registered := true, network := "network123" } := by
  unfold Spec; decide
