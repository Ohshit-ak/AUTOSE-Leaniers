import ContractForge
open ContractForge

-- 4/ease-of-use/R8: Frequently-executed System transactions must be designed so that they can be completed with a small number of interactions (e.g. mouse clicks).
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  transactions : List String
  maxInteractions : Nat
  deriving DecidableEq, Repr

structure Output where
  completed : Bool
  interactions : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.transactions.length > 0 ∧ 1 ≤ i.maxInteractions
  post := fun i o => o.completed = true ↔
                     (o.interactions ≤ i.maxInteractions) ∧
                     (o.interactions = i.transactions.length →
                      o.interactions = i.transactions.length - 1)

example : Spec.pre { transactions := ["login", "view cart", "checkout"], maxInteractions := 3 } ∧
          Spec.post { transactions := ["login", "view cart", "checkout"], maxInteractions := 3 }
                    { completed := true, interactions := 2 } := by
  unfold Spec; decide
