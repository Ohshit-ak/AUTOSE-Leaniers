import ContractForge
open ContractForge

-- 11.2.2.1: 11.2.2.1 Functional numbers must be unique within the domain of operation. Since the number must be independent of networks, each number must be unique across all networks (including implementation of EIRENE facilities on public networks). (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  functionalNumber : String
  networks        : List String
  deriving DecidableEq, Repr

structure Output where
  unique : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ ""
  post := fun i o => o.unique = true ↔
    (∀ n1 ∈ i.networks, ∀ n2 ∈ i.networks, n1 ≠ n2 →
      (n1.contains i.functionalNumber = false) ∨
      (n2.contains i.functionalNumber = false))

example : Spec.pre { functionalNumber := "F123", networks := [] } ∧ Spec.post { functionalNumber := "F123", networks := [] } { unique := true } := by
  unfold Spec; decide
