import ContractForge
open ContractForge

-- 2.1.1/I1: The VMU will create the vouchers and sell it to clients through distributors

-- L0 spec

structure Voucher where
  id : Nat
  value : Nat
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
                     o.distributors = i.distributors.map (fun d => { name := d.name, vouchersSold := d.vouchersSold + o.vouchersSold.length / i.vouchers.length }) ∧
                     o.clients = i.clients.map (fun c => { name := c.name, vouchersReceived := c.vouchersReceived + o.vouchersSold.length / i.vouchers.length })

example : Spec.pre { vouchers := [{ id := 1, value := 100 }],
                     distributors := [{ name := "D1", vouchersSold := 0 }],
                     clients := [{ name := "C1", vouchersReceived := 0 }] } ∧
          Spec.post { vouchers := [{ id := 1, value := 100 }],
                      distributors := [{ name := "D1", vouchersSold := 0 }],
                      clients := [{ name := "C1", vouchersReceived := 0 }] }
                    { vouchersSold := [{ id := 1, value := 100 }],
                      distributors := [{ name := "D1", vouchersSold := 1 }],
                      clients := [{ name := "C1", vouchersReceived := 1 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  vouchersSold : List Voucher
  distributors : List Distributor
  clients : List Client
  deriving DecidableEq, Repr

def ComputeVouchersSoldContract : Contract Input Mid where
  pre  := fun i => i.vouchers.length > 0
  post := fun i m => (m.vouchersSold.length = i.vouchers.length ∧
                     ∀ v ∈ m.vouchersSold, v ∈ i.vouchers) ∧ m.distributors = i.distributors ∧ m.clients = i.clients

def DistributeVouchersContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.vouchersSold = m.vouchersSold ∧
                     o.distributors = m.distributors.map (fun d => { name := d.name, vouchersSold := d.vouchersSold + o.vouchersSold.length / m.vouchersSold.length }) ∧
                     o.clients = m.clients.map (fun c => { name := c.name, vouchersReceived := c.vouchersReceived + o.vouchersSold.length / m.vouchersSold.length })



theorem po1 : Contract.Compatible ComputeVouchersSoldContract DistributeVouchersContract := by
  discharge_po1 [ComputeVouchersSoldContract, DistributeVouchersContract, Spec]

theorem po2 : Contract.Refines (ComputeVouchersSoldContract.seq DistributeVouchersContract) Spec := by
  discharge_po2 [ComputeVouchersSoldContract, DistributeVouchersContract, Spec]

-- L2 ComputeVouchersSoldContract (success=True)

def ComputeVouchersSoldContractImpl (x : Input) : Mid :=
  { vouchersSold := x.vouchers.filter (fun v => decide (v ∈ x.vouchers)),
    distributors := x.distributors,
    clients := x.clients }

theorem ComputeVouchersSoldContractImpl_ok : ComputeVouchersSoldContract.Satisfies ComputeVouchersSoldContractImpl := by
  discharge_po3 [ComputeVouchersSoldContract, ComputeVouchersSoldContractImpl]

-- L2 DistributeVouchersContract (success=True)

def DistributeVouchersContractImpl (x : Mid) : Output :=
  { vouchersSold := x.vouchersSold,
    distributors := x.distributors.map (fun d => { name := d.name, vouchersSold := d.vouchersSold + x.vouchersSold.length / x.vouchersSold.length }),
    clients := x.clients.map (fun c => { name := c.name, vouchersReceived := c.vouchersReceived + x.vouchersSold.length / x.vouchersSold.length }) }

theorem DistributeVouchersContractImpl_ok : DistributeVouchersContract.Satisfies DistributeVouchersContractImpl := by
  discharge_po3 [DistributeVouchersContract, DistributeVouchersContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DistributeVouchersContractImpl ∘ ComputeVouchersSoldContractImpl) :=
  Contract.system_sound po1 po2 ComputeVouchersSoldContractImpl_ok DistributeVouchersContractImpl_ok
