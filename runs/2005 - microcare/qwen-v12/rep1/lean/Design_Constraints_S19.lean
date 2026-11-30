import ContractForge
open ContractForge

-- Design Constraints/S19: Cumulative Total Amount will show in Report footer for the previous payment done.
-- compiles: True · rejects_bad_example: True · checked: True

structure PaymentRecord where
  amount : Nat
  deriving DecidableEq, Repr

structure Report where
  footer : PaymentRecord
  deriving DecidableEq, Repr

structure Input where
  previousPayments : List PaymentRecord
  deriving DecidableEq, Repr

structure Output where
  footer : PaymentRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.previousPayments.Nodup
  post := fun i o => o.footer.amount = (i.previousPayments.map (·.amount)).sum ∧
                     o.footer.amount = (i.previousPayments.map (·.amount)).sum

example : Spec.pre { previousPayments := [{ amount := 100 }, { amount := 200 }] } ∧
          Spec.post { previousPayments := [{ amount := 100 }, { amount := 200 }] }
                    { footer := { amount := 300 } } := by
  unfold Spec; decide
