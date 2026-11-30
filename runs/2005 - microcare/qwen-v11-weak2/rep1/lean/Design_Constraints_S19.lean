import ContractForge
open ContractForge

-- Design Constraints/S19: Cumulative Total Amount will show in Report footer for the previous payment done.
-- compiles: True · rejects_bad_example: None · checked: True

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
