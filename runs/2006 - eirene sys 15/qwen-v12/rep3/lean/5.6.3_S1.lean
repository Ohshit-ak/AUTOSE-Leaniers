import ContractForge
open ContractForge

-- 5.6.3/S1: A means of directed network selection should be provided to ensure that the MS registers with the required network.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  networks : List String
  selected : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected ≠ "" ∧ i.selected ∈ i.networks
  post := fun i o => o.registered = true ↔ o.network = i.selected

example : Spec.pre { networks := ["network1", "network2"], selected := "network1" } ∧
          Spec.post { networks := ["network1", "network2"], selected := "network1" }
                    { registered := true, network := "network1" } := by
  unfold Spec; decide
