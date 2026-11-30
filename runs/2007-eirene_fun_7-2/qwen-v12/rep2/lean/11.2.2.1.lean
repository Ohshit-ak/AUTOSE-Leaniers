import ContractForge
open ContractForge

-- 11.2.2.1: 11.2.2.1 Functional numbers must be unique within the domain of operation. Since the number must be independent of networks, each number must be unique across all networks (including implementation of EIRENE facilities on public networks). (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure FunctionalNumber where
  value : Nat
  deriving DecidableEq, Repr

structure Input where
  numbers : List FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  numbers : List FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.numbers.Nodup ∧
                     (∀ n ∈ o.numbers, ∃ n' ∈ i.numbers, n.value = n'.value) ∧
                     (o.numbers = [] ↔ i.numbers = [])

example : Spec.pre { numbers := [{ value := 1 }, { value := 2 }] } ∧
          Spec.post { numbers := [{ value := 1 }, { value := 2 }] }
                    { numbers := [{ value := 1 }, { value := 2 }] } := by
  unfold Spec; decide

example : Spec.pre { numbers := [] } ∧
          Spec.post { numbers := [] }
                    { numbers := [] } := by
  unfold Spec; decide
