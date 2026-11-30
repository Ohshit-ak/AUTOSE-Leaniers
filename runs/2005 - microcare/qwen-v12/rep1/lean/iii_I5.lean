import ContractForge
open ContractForge

-- iii/I5: According to the number of vouchers required by the distributor, the system should allocate the relevant vouchers with their numbers and batch numbers based on the stock.
-- compiles: True · rejects_bad_example: None · checked: True

structure Voucher where
  number : Nat
  batch  : Nat
  deriving DecidableEq, Repr

structure Input where
  vouchersRequired : Nat
  stock            : List Voucher
  deriving DecidableEq, Repr

structure Output where
  vouchersAllocated : List Voucher
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.stock.Nodup
  post := fun i o => o.vouchersAllocated.length = i.vouchersRequired ∧
                     (∀ v ∈ o.vouchersAllocated, ∃ v' ∈ i.stock, v = v') ∧
                     o.vouchersAllocated.Nodup

example : Spec.pre { vouchersRequired := 0, stock := [{ number := 101, batch := 2020 }] } ∧ Spec.post { vouchersRequired := 0, stock := [{ number := 101, batch := 2020 }] } { vouchersAllocated := [] } := by
  unfold Spec; decide
