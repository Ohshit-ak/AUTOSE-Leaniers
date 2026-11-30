import ContractForge
open ContractForge

-- 7.2.3.12: 7.2.3.12 It shall be possible for the user to find and display stored numbers and their information. (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure NumberInfo where
  number : Nat
  info   : String
  deriving DecidableEq, Repr

structure Input where
  numbers : List NumberInfo
  query   : String
  deriving DecidableEq, Repr

structure Output where
  results : List NumberInfo
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.numbers ∧ it.info.contains i.query) ∧
    o.results.length ≤ 100 ∧
    List.Pairwise (fun a b => a.number ≤ b.number) o.results

example : Spec.pre { numbers := [{ number := 123, info := "Info1" }, { number := 456, info := "Info2" }], query := "123" } ∧ Spec.post { numbers := [{ number := 123, info := "Info1" }, { number := 456, info := "Info2" }], query := "123" } { results := [] } := by
  unfold Spec; decide
