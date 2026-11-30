import ContractForge
open ContractForge

-- iii/I5: According to the number of vouchers required by the distributor, the system should allocate the relevant vouchers with their numbers and batch numbers based on the stock.
-- compiles: True · rejects_bad_example: True · checked: True

structure Voucher where
  number : Nat
  batch  : Nat
  deriving DecidableEq, Repr

structure Input where
  distributor : String
  required    : Nat
  vouchers    : List Voucher
  stock       : Nat
  deriving DecidableEq, Repr

structure Output where
  allocated : List Voucher
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.required ≤ i.stock
  post := fun i o => o.allocated.length = i.required ∧
                     ∀ v ∈ o.allocated, v ∈ i.vouchers ∧
                     ∃ v' ∈ i.vouchers, v.number = v'.number ∧ v.batch = v'.batch

example : Spec.pre { distributor := "D1", required := 0, vouchers := [{ number := 1, batch := 100 }], stock := 5 } ∧ Spec.post { distributor := "D1", required := 0, vouchers := [{ number := 1, batch := 100 }], stock := 5 } { allocated := [] } := by
  unfold Spec; decide
