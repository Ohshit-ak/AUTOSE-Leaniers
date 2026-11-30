import ContractForge
open ContractForge

-- 2.1.1/I1: The VMU will create the vouchers and sell it to clients through distributors
-- compiles: False · rejects_bad_example: None · checked: False

structure Voucher where
  id : Nat
  amount : Nat
  deriving DecidableEq, Repr

structure Distributor where
  name : String
  vouchersSold : Nat
  deriving DecidableEq, Repr

structure Client where
  name : String
  vouchersReceived : Nat
  deriving DecidableEq, Repr

structure Input where
  vouchers : List Voucher
  distributors : List Distributor
  clients : List Client
  deriving DecidableEq, Repr

structure Output where
  vouchersSold : List Voucher
  distributors : List Distributor
  clients : List Client
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vouchers.length > 0
  post := fun i o => o.vouchersSold.length = i.vouchers.length ∧
                     o.distributors.length = i.distributors.length ∧
                     o.clients.length = i.clients.length ∧
                     (∀ v ∈ o.vouchersSold, v ∈ i.vouchers) ∧
                     (∀ d ∈ o.distributors, d ∈ i.distributors) ∧
                     (∀ c ∈ o.clients, c ∈ i.clients) ∧
                     (∀ v ∈ o.vouchersSold, ∃ v' ∈ i.vouchers, v.id = v'.id ∧
                      ∃ d ∈ i.distributors, d.vouchersSold = d.vouchersSold + 1 ∧
                      ∃ c ∈ i.clients, c.vouchersReceived = c.vouchersReceived + 1)

example : Spec.pre { vouchers := [{ id := 1, amount := 100 }],
                     distributors := [{ name := "D1", vouchersSold := 0 }],
                     clients := [{ name := "C1", vouchersReceived := 0 }] } ∧
          Spec.post { vouchers := [{ id := 1, amount := 100 }],
                      distributors := [{ name := "D1", vouchersSold := 1 }],
                      clients := [{ name := "C1", vouchersReceived := 1 }] }
                    { vouchersSold := [{ id := 1, amount := 100 }],
                      distributors := [{ name := "D1", vouchersSold := 1 }],
                      clients := [{ name := "C1", vouchersReceived := 1 }] } := by
  unfold Spec; decide
