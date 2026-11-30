import ContractForge
open ContractForge

-- 11.2.2.1: 11.2.2.1 Functional numbers must be unique within the domain of operation. Since the number must be independent of networks, each number must be unique across all networks (including implementation of EIRENE facilities on public networks). (M)

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { numbers := (x.numbers.filter (fun n => ∃ n' ∈ x.numbers, n.value = n'.value)).map (fun n => n) }
