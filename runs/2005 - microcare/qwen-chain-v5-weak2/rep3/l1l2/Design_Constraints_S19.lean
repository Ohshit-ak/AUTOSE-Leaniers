import ContractForge
open ContractForge

-- Design Constraints/S19: Cumulative Total Amount will show in Report footer for the previous payment done.

-- L0 spec

structure PaymentRecord where
  amount : Nat
  date   : Nat
  deriving DecidableEq, Repr

structure Input where
  amounts : List PaymentRecord
  previousAmount : Nat
  deriving DecidableEq, Repr

structure Output where
  cumulativeTotal : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.amounts.length > 0
  post := fun i o =>
    (o.cumulativeTotal = i.previousAmount ↔
      ∃ p ∈ i.amounts, p.amount = i.previousAmount) ∧
    (o.cumulativeTotal = (i.amounts.map (fun x => x.amount)).sum ↔
      o.cumulativeTotal ≠ i.previousAmount)

example : Spec.pre { amounts := [{ amount := 100, date := 20230101 },
                                  { amount := 200, date := 20230102 }],
                     previousAmount := 100 } ∧
          Spec.post { amounts := [{ amount := 100, date := 20230101 },
                                   { amount := 200, date := 20230102 }],
                      previousAmount := 100 }
                    { cumulativeTotal := 100 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { cumulativeTotal := if ∃ p ∈ x.amounts, p.amount = x.previousAmount then x.previousAmount else (x.amounts.map (fun x => x.amount)).sum }
