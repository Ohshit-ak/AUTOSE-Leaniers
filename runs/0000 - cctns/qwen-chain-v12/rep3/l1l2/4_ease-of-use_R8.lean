import ContractForge
open ContractForge

-- 4/ease-of-use/R8: Frequently-executed System transactions must be designed so that they can be completed with a small number of interactions (e.g. mouse clicks).

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { completed := true, interactions := min x.transactions.length x.maxInteractions }
