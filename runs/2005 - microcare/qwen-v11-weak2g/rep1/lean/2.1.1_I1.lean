import ContractForge
open ContractForge

-- 2.1.1/I1: The VMU will create the vouchers and sell it to clients through distributors
-- compiles: True · rejects_bad_example: None · checked: False

structure Voucher where
  id : Nat
  amount : Nat
  deriving DecidableEq, Repr

structure Distributor where
  name : String
  vouchersSold : Nat
  deriving DecidableEq, Repr

structure Input where
  vouchers : List Voucher
  distributors : List Distributor
  deriving DecidableEq, Repr

structure Output where
  vouchersSold : List Voucher
  distributorsSold : List Distributor
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vouchers.length > 0
  post := fun i o => 
    o.vouchersSold.length = i.vouchers.length ∧
    o.distributorsSold.length = i.distributors.length ∧
    ∀ v ∈ o.vouchersSold, v ∈ i.vouchers ∧ v.amount > 0 ∧
    ∀ d ∈ o.distributorsSold, d.vouchersSold = d.vouchersSold + 1

example : Spec.pre { vouchers := [{ id := 1, amount := 1000 }], distributors := [] } ∧ Spec.post { vouchers := [{ id := 1, amount := 1000 }], distributors := [] } { vouchersSold := [{ id := 1, amount := 1000 }], distributorsSold := [] } := by
  unfold Spec; decide
