import ContractForge
open ContractForge

-- iii/I5: According to the number of vouchers required by the distributor, the system should allocate the relevant vouchers with their numbers and batch numbers based on the stock.

-- L0 spec

structure Voucher where
  number : Nat
  batchNumber : Nat
  deriving DecidableEq, Repr

structure Input where
  distributorId : Nat
  voucherCount : Nat
  stock : List Voucher
  deriving DecidableEq, Repr

structure Output where
  allocatedVouchers : List Voucher
  succeeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.voucherCount > 0 ∧ i.stock.Nodup
  post := fun i o =>
    (o.succeeded = true ↔ o.allocatedVouchers.length = i.voucherCount) ∧
    (∀ v ∈ o.allocatedVouchers, v ∈ i.stock) ∧
    (o.succeeded = false → o.allocatedVouchers = [])

example : Spec.pre { distributorId := 1, voucherCount := 5,
                     stock := [{ number := 101, batchNumber := 1001 },
                               { number := 102, batchNumber := 1002 },
                               { number := 103, batchNumber := 1003 },
                               { number := 104, batchNumber := 1004 },
                               { number := 105, batchNumber := 1005 }] } ∧
          Spec.post { distributorId := 1, voucherCount := 5,
                      stock := [{ number := 101, batchNumber := 1001 },
                                { number := 102, batchNumber := 1002 },
                                { number := 103, batchNumber := 1003 },
                                { number := 104, batchNumber := 1004 },
                                { number := 105, batchNumber := 1005 }] }
                    { allocatedVouchers := [{ number := 101, batchNumber := 1001 },
                                             { number := 102, batchNumber := 1002 },
                                             { number := 103, batchNumber := 1003 },
                                             { number := 104, batchNumber := 1004 },
                                             { number := 105, batchNumber := 1005 }], succeeded := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  allocatedVouchers : List Voucher
  deriving DecidableEq, Repr

def AllocateVouchersContract : Contract Input Mid where
  pre  := fun i => i.voucherCount > 0 ∧ i.stock.Nodup
  post := fun i m => m.allocatedVouchers.length = i.voucherCount ∧
                     (∀ v ∈ m.allocatedVouchers, v ∈ i.stock)

def DistributeVouchersContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.succeeded = true ∧
                     o.allocatedVouchers = m.allocatedVouchers ∧
                     (o.succeeded = false → o.allocatedVouchers = [])

theorem po1 : Contract.Compatible AllocateVouchersContract DistributeVouchersContract := by
  discharge_po1 [AllocateVouchersContract, DistributeVouchersContract, Spec]

theorem po2 : Contract.Refines (AllocateVouchersContract.seq DistributeVouchersContract) Spec := by
  discharge_po2 [AllocateVouchersContract, DistributeVouchersContract, Spec]

-- L2 AllocateVouchersContract (success=False)

def AllocateVouchersContractImpl (x : Input) : Mid :=
  { allocatedVouchers := x.stock.take x.voucherCount }

-- L2 DistributeVouchersContract (success=True)

def DistributeVouchersContractImpl (x : Mid) : Output :=
  { allocatedVouchers := x.allocatedVouchers,
    succeeded := true }

theorem DistributeVouchersContractImpl_ok : DistributeVouchersContract.Satisfies DistributeVouchersContractImpl := by
  discharge_po3 [DistributeVouchersContract, DistributeVouchersContractImpl]
