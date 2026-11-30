import ContractForge
open ContractForge

-- L1 architecture of ClaimSys (generated; statements by the harness)

-- locked context sha de0cddad4bb6; chain: Distributor → Claim → Amount

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_1_i11
-- 1./I11
structure Voucher where
  barcode : String
  clientID : String
  partnerID : String
  deriving DecidableEq, Repr

structure Input where
  barcode : String
  clientID : String
  partnerID : String
  deriving DecidableEq, Repr

structure Output where
  voucher : Voucher
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.barcode ≠ "" ∧ i.clientID ≠ "" ∧ i.partnerID ≠ ""
  post := fun i o => o.voucher = { barcode := i.barcode, clientID := i.clientID, partnerID := i.partnerID }
end L0_1_i11

namespace L0_2_1_1_i1
-- 2.1.1/I1
structure Input where
  vouchersCreated : Nat
  deriving DecidableEq, Repr

structure Output where
  vouchersSold    : Nat
  distributors    : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.vouchersCreated
  post := fun i o => o.vouchersSold = i.vouchersCreated ∧
                     o.distributors.Nodup ∧
                     o.distributors.length > 0
end L0_2_1_1_i1

namespace L0_2_1_1_i11
-- 2.1.1/I11
structure Input where
  claims : List String
  batch  : Nat
  deriving DecidableEq, Repr

structure Output where
  processedClaims : List String
  newBatch        : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claims.Nodup
  post := fun i o => (o.processedClaims.length ≤ i.claims.length) ∧
                     (o.newBatch = i.batch + 1) ∧
                     (o.processedClaims.length > 0 →
                      ∃ c ∈ o.processedClaims, ∃ vspClaim ∈ i.claims, vspClaim = c) ∧
                     (o.processedClaims.length = 0 →
                      ∀ c ∈ i.claims, o.processedClaims.contains c → False)
end L0_2_1_1_i11

namespace L0_2_1_1_i12
-- 2.1.1/I12
structure Input where
  reportType : String
  financialData : List String
  medicalData : List String
  deriving DecidableEq, Repr

structure Output where
  sentToMSIU : Bool
  reportType : String
  financialData : List String
  medicalData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.reportType = "BiMonth" ∨ i.reportType = "Monthly" ∧ i.financialData.Nodup ∧ i.medicalData.Nodup
  post := fun i o => o.sentToMSIU = true ∧
                     (o.reportType = i.reportType ∧
                      o.financialData = i.financialData ∧
                      o.medicalData = i.medicalData)
end L0_2_1_1_i12

namespace L0_3_s2
-- 3./S2
structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  data  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.data.isEmpty → o.valid = false) ∧
    (i.data.isEmpty → o.data = "") ∧
    (i.data.length ≤ 100 → i.data.length ≥ 1 → o.valid = true) ∧
    (i.data.length > 100 → o.valid = false) ∧
    (o.data = i.data)
end L0_3_s2

namespace L0_assumptions_i2_2
-- Assumptions/I2#2
structure Treatment where
  id   : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  treatments : List Treatment
  userAction  : String
  deriving DecidableEq, Repr

structure Output where
  treatments : List Treatment
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userAction ≠ "edit" ∧ i.userAction ≠ "delete"
  post := fun i o => o.treatments = i.treatments
end L0_assumptions_i2_2

namespace L0_design_constraints_i17
-- Design Constraints/I17
structure Claim where
  status     : String
  reason     : Option String
  mandatoryInfo : String
  data       : String
  deriving DecidableEq, Repr

structure Input where
  claim : Claim
  deriving DecidableEq, Repr

structure Output where
  status     : String
  reason     : Option String
  mandatoryInfo : String
  data       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claim.status ≠ "Accepted"
  post := fun i o => (o.status = "Rejection" ∨ o.status = "Quarantine") ↔
                     (i.claim.status = "Rejection" ∨ i.claim.status = "Quarantine") ∧
                     (o.status = "Rejection" → o.reason = i.claim.reason) ∧
                     (o.status = "Quarantine" → o.reason = i.claim.reason) ∧
                     o.mandatoryInfo = i.claim.mandatoryInfo ∧
                     o.data = i.claim.data
end L0_design_constraints_i17

namespace L0_design_constraints_i3
-- Design Constraints/I3
structure Voucher where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  voucherNumbers : List Nat
  withholding    : Option Nat
  deriving DecidableEq, Repr

structure Output where
  voucherNumbers : List Nat
  withholding    : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.voucherNumbers = i.voucherNumbers ∧
                     o.withholding = i.withholding
end L0_design_constraints_i3

namespace L0_design_constraints_i9
-- Design Constraints/I9
structure Input where
  distributorId : Nat
  childRecords   : Nat
  deriving DecidableEq, Repr

structure Output where
  deleted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.deleted = true ↔
    (i.childRecords = 0)
end L0_design_constraints_i9

namespace L0_design_constraints_s2
-- Design Constraints/S2
structure Input where
  distributorId : Nat
  voucherDetails : String
  deriving DecidableEq, Repr

structure Output where
  updated : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distributorId ≠ 0 ∧ i.voucherDetails ≠ ""
  post := fun i o => o.updated = true ∧
    (o.message = "Distributor master information updated successfully." ↔
     i.voucherDetails ≠ "new details") ∧
    (o.message = "No changes needed." ↔
     i.voucherDetails = "new details")
end L0_design_constraints_s2

namespace L0_design_constraints_s2_6
-- Design Constraints/S2#6
structure Claim where
  amount : Nat
  code   : String
  deriving DecidableEq, Repr

structure Input where
  claims : List Claim
  maxAmount : Nat
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claims.Nodup ∧ 0 < i.maxAmount
  post := fun i o =>
    (o.accepted = true ↔
      ∃ c ∈ i.claims, c.amount ≤ i.maxAmount) ∧
    (o.accepted = false →
      o.message = "All claims exceed the maximum amount.")
end L0_design_constraints_s2_6

namespace L0_i_s2
-- i/S2
structure Distributor where
  code      : String
  name      : String
  address   : String
  locations : List String
  businessType : String
  deriving DecidableEq, Repr

structure Input where
  distributors : List Distributor
  deriving DecidableEq, Repr

structure Output where
  distributors : List Distributor
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distributors.Nodup ∧
                   i.distributors.all (fun d => d.code ≠ "" ∧
                                                d.name ≠ "" ∧
                                                d.address ≠ "" ∧
                                                d.locations.Nodup ∧
                                                d.businessType ≠ "")
  post := fun i o => o.distributors = i.distributors.filter (fun d => d.code ≠ "" ∧
                                                                      d.name ≠ "" ∧
                                                                      d.address ≠ "" ∧
                                                                      d.locations.Nodup ∧
                                                                      d.businessType ≠ "")
end L0_i_s2

namespace L0_iii_i5
-- iii/I5
structure Voucher where
  number : Nat
  batch  : Nat
  deriving DecidableEq, Repr

structure Input where
  distributorId : Nat
  requiredCount : Nat
  vouchersStock : List Voucher
  deriving DecidableEq, Repr

structure Output where
  allocatedCount : Nat
  allocatedVouchers : List Voucher
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.requiredCount ≤ i.vouchersStock.length
  post := fun i o => o.allocatedCount = i.requiredCount ∧
                     o.allocatedVouchers.length = i.requiredCount ∧
                     (∀ v ∈ o.allocatedVouchers, v ∈ i.vouchersStock) ∧
                     (∀ v ∈ i.vouchersStock, v ∈ o.allocatedVouchers → v.batch = v.batch)
end L0_iii_i5

namespace L0_iv_s3
-- iv/S3
structure Claim where
  status : String
  deriving DecidableEq, Repr

structure Input where
  isRejection : Bool
  claim       : Claim
  deriving DecidableEq, Repr

structure Output where
  claim       : Claim
  sendingBack : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isRejection = true
  post := fun i o => (o.claim.status = "Rejected" ↔ i.isRejection) ∧
                     (o.sendingBack = true ↔ i.isRejection)
end L0_iv_s3

/-- Messages of ClaimSys: a request to and a response from each operation. -/
inductive ClaimSysMsg where
  | req_1_i11 (i : L0_1_i11.Input)
  | res_1_i11 (o : L0_1_i11.Output)
  | req_2_1_1_i1 (i : L0_2_1_1_i1.Input)
  | res_2_1_1_i1 (o : L0_2_1_1_i1.Output)
  | req_2_1_1_i11 (i : L0_2_1_1_i11.Input)
  | res_2_1_1_i11 (o : L0_2_1_1_i11.Output)
  | req_2_1_1_i12 (i : L0_2_1_1_i12.Input)
  | res_2_1_1_i12 (o : L0_2_1_1_i12.Output)
  | req_3_s2 (i : L0_3_s2.Input)
  | res_3_s2 (o : L0_3_s2.Output)
  | req_assumptions_i2_2 (i : L0_assumptions_i2_2.Input)
  | res_assumptions_i2_2 (o : L0_assumptions_i2_2.Output)
  | req_design_constraints_i17 (i : L0_design_constraints_i17.Input)
  | res_design_constraints_i17 (o : L0_design_constraints_i17.Output)
  | req_design_constraints_i3 (i : L0_design_constraints_i3.Input)
  | res_design_constraints_i3 (o : L0_design_constraints_i3.Output)
  | req_design_constraints_i9 (i : L0_design_constraints_i9.Input)
  | res_design_constraints_i9 (o : L0_design_constraints_i9.Output)
  | req_design_constraints_s2 (i : L0_design_constraints_s2.Input)
  | res_design_constraints_s2 (o : L0_design_constraints_s2.Output)
  | req_design_constraints_s2_6 (i : L0_design_constraints_s2_6.Input)
  | res_design_constraints_s2_6 (o : L0_design_constraints_s2_6.Output)
  | req_i_s2 (i : L0_i_s2.Input)
  | res_i_s2 (o : L0_i_s2.Output)
  | req_iii_i5 (i : L0_iii_i5.Input)
  | res_iii_i5 (o : L0_iii_i5.Output)
  | req_iv_s3 (i : L0_iv_s3.Input)
  | res_iv_s3 (o : L0_iv_s3.Output)

/-- The system spec of ClaimSys: every L0 spec of the group, one case per operation. -/
def ClaimSysSystemSpec : Contract ClaimSysMsg ClaimSysMsg where
  pre := fun m => match m with
    | .req_1_i11 i => L0_1_i11.Spec.pre i
    | .req_2_1_1_i1 i => L0_2_1_1_i1.Spec.pre i
    | .req_2_1_1_i11 i => L0_2_1_1_i11.Spec.pre i
    | .req_2_1_1_i12 i => L0_2_1_1_i12.Spec.pre i
    | .req_3_s2 i => L0_3_s2.Spec.pre i
    | .req_assumptions_i2_2 i => L0_assumptions_i2_2.Spec.pre i
    | .req_design_constraints_i17 i => L0_design_constraints_i17.Spec.pre i
    | .req_design_constraints_i3 i => L0_design_constraints_i3.Spec.pre i
    | .req_design_constraints_i9 i => L0_design_constraints_i9.Spec.pre i
    | .req_design_constraints_s2 i => L0_design_constraints_s2.Spec.pre i
    | .req_design_constraints_s2_6 i => L0_design_constraints_s2_6.Spec.pre i
    | .req_i_s2 i => L0_i_s2.Spec.pre i
    | .req_iii_i5 i => L0_iii_i5.Spec.pre i
    | .req_iv_s3 i => L0_iv_s3.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_1_i11 i => ∃ o, m' = .res_1_i11 o ∧ L0_1_i11.Spec.post i o
    | .req_2_1_1_i1 i => ∃ o, m' = .res_2_1_1_i1 o ∧ L0_2_1_1_i1.Spec.post i o
    | .req_2_1_1_i11 i => ∃ o, m' = .res_2_1_1_i11 o ∧ L0_2_1_1_i11.Spec.post i o
    | .req_2_1_1_i12 i => ∃ o, m' = .res_2_1_1_i12 o ∧ L0_2_1_1_i12.Spec.post i o
    | .req_3_s2 i => ∃ o, m' = .res_3_s2 o ∧ L0_3_s2.Spec.post i o
    | .req_assumptions_i2_2 i => ∃ o, m' = .res_assumptions_i2_2 o ∧ L0_assumptions_i2_2.Spec.post i o
    | .req_design_constraints_i17 i => ∃ o, m' = .res_design_constraints_i17 o ∧ L0_design_constraints_i17.Spec.post i o
    | .req_design_constraints_i3 i => ∃ o, m' = .res_design_constraints_i3 o ∧ L0_design_constraints_i3.Spec.post i o
    | .req_design_constraints_i9 i => ∃ o, m' = .res_design_constraints_i9 o ∧ L0_design_constraints_i9.Spec.post i o
    | .req_design_constraints_s2 i => ∃ o, m' = .res_design_constraints_s2 o ∧ L0_design_constraints_s2.Spec.post i o
    | .req_design_constraints_s2_6 i => ∃ o, m' = .res_design_constraints_s2_6 o ∧ L0_design_constraints_s2_6.Spec.post i o
    | .req_i_s2 i => ∃ o, m' = .res_i_s2 o ∧ L0_i_s2.Spec.post i o
    | .req_iii_i5 i => ∃ o, m' = .res_iii_i5 o ∧ L0_iii_i5.Spec.post i o
    | .req_iv_s3 i => ∃ o, m' = .res_iv_s3 o ∧ L0_iv_s3.Spec.post i o
    | _ => False

-- ===== component Distributor =====

def Distributor_pre_1_i11 (i : L0_1_i11.Input) : Prop := i.barcode ≠ "" ∧ i.clientID ≠ "" ∧ i.partnerID ≠ ""
def Distributor_post_1_i11 (i : L0_1_i11.Input) (o : L0_1_i11.Output) : Prop := o.voucher = { barcode := i.barcode, clientID := i.clientID, partnerID := i.partnerID }

def Distributor_pre_2_1_1_i1 (i : L0_2_1_1_i1.Input) : Prop := 0 < i.vouchersCreated
def Distributor_post_2_1_1_i1 (i : L0_2_1_1_i1.Input) (o : L0_2_1_1_i1.Output) : Prop := 
  o.vouchersSold = i.vouchersCreated ∧ o.distributors.Nodup ∧ o.distributors.length > 0

def Distributor_pre_design_constraints_i3 (i : L0_design_constraints_i3.Input) : Prop := true
def Distributor_post_design_constraints_i3 (i : L0_design_constraints_i3.Input) (o : L0_design_constraints_i3.Output) : Prop := 
  o.voucherNumbers = i.voucherNumbers ∧ o.withholding = i.withholding

def Distributor_pre_design_constraints_i9 (i : L0_design_constraints_i9.Input) : Prop := true
def Distributor_post_design_constraints_i9 (i : L0_design_constraints_i9.Input) (o : L0_design_constraints_i9.Output) : Prop := o.deleted = true ↔ i.childRecords = 0

def Distributor_pre_design_constraints_s2 (i : L0_design_constraints_s2.Input) : Prop := i.distributorId ≠ 0 ∧ i.voucherDetails ≠ ""
def Distributor_post_design_constraints_s2 (i : L0_design_constraints_s2.Input) (o : L0_design_constraints_s2.Output) : Prop := o.updated = true ∧
  (o.message = "Distributor master information updated successfully." ↔
   i.voucherDetails ≠ "new details") ∧
  (o.message = "No changes needed." ↔
   i.voucherDetails = "new details")

def Distributor_pre_i_s2 (i : L0_i_s2.Input) : Prop := i.distributors.Nodup ∧
                                                         i.distributors.all (fun d => d.code ≠ "" ∧
                                                                                      d.name ≠ "" ∧
                                                                                      d.address ≠ "" ∧
                                                                                      d.locations.Nodup ∧
                                                                                      d.businessType ≠ "")

def Distributor_post_i_s2 (i : L0_i_s2.Input) (o : L0_i_s2.Output) : Prop := o.distributors = i.distributors.filter (fun d => d.code ≠ "" ∧
                                                                                                                        d.name ≠ "" ∧
                                                                                                                        d.address ≠ "" ∧
                                                                                                                        d.locations.Nodup ∧
                                                                                                                        d.businessType ≠ "")

def Distributor_pre_iii_i5 (i : L0_iii_i5.Input) : Prop := i.requiredCount ≤ i.vouchersStock.length
def Distributor_post_iii_i5 (i : L0_iii_i5.Input) (o : L0_iii_i5.Output) : Prop := 
  o.allocatedCount = i.requiredCount ∧
  o.allocatedVouchers.length = i.requiredCount ∧
  ∀ v, v ∈ o.allocatedVouchers → v ∈ i.vouchersStock ∧
  ∀ v, v ∈ i.vouchersStock → v ∈ o.allocatedVouchers → v.batch = v.batch

/-- Component Distributor: owns 1./I11, 2.1.1/I1, Design Constraints/I3, Design Constraints/I9, Design Constraints/S2, i/S2, iii/I5. -/
def DistributorContract : Contract ClaimSysMsg ClaimSysMsg where
  pre := fun m => match m with
    | .req_1_i11 i => Distributor_pre_1_i11 i
    | .req_2_1_1_i1 i => Distributor_pre_2_1_1_i1 i
    | .req_2_1_1_i11 i => L0_2_1_1_i11.Spec.pre i
    | .req_2_1_1_i12 i => L0_2_1_1_i12.Spec.pre i
    | .req_3_s2 i => L0_3_s2.Spec.pre i
    | .req_assumptions_i2_2 i => L0_assumptions_i2_2.Spec.pre i
    | .req_design_constraints_i17 i => L0_design_constraints_i17.Spec.pre i
    | .req_design_constraints_i3 i => Distributor_pre_design_constraints_i3 i
    | .req_design_constraints_i9 i => Distributor_pre_design_constraints_i9 i
    | .req_design_constraints_s2 i => Distributor_pre_design_constraints_s2 i
    | .req_design_constraints_s2_6 i => L0_design_constraints_s2_6.Spec.pre i
    | .req_i_s2 i => Distributor_pre_i_s2 i
    | .req_iii_i5 i => Distributor_pre_iii_i5 i
    | .req_iv_s3 i => L0_iv_s3.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_1_i11 i => ∃ o, m' = .res_1_i11 o ∧ Distributor_post_1_i11 i o
    | .req_2_1_1_i1 i => ∃ o, m' = .res_2_1_1_i1 o ∧ Distributor_post_2_1_1_i1 i o
    | .req_design_constraints_i3 i => ∃ o, m' = .res_design_constraints_i3 o ∧ Distributor_post_design_constraints_i3 i o
    | .req_design_constraints_i9 i => ∃ o, m' = .res_design_constraints_i9 o ∧ Distributor_post_design_constraints_i9 i o
    | .req_design_constraints_s2 i => ∃ o, m' = .res_design_constraints_s2 o ∧ Distributor_post_design_constraints_s2 i o
    | .req_i_s2 i => ∃ o, m' = .res_i_s2 o ∧ Distributor_post_i_s2 i o
    | .req_iii_i5 i => ∃ o, m' = .res_iii_i5 o ∧ Distributor_post_iii_i5 i o
    | _ => m' = m

theorem trace_pre_Distributor_1_i11 : ∀ i : L0_1_i11.Input, L0_1_i11.Spec.pre i → Distributor_pre_1_i11 i := by
  intros
  first
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_1_i11 Distributor_post_1_i11 at *; simp_all; done)
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_post_Distributor_1_i11 : ∀ (i : L0_1_i11.Input) (o : L0_1_i11.Output), L0_1_i11.Spec.pre i → Distributor_post_1_i11 i o → L0_1_i11.Spec.post i o := by
  intros
  first
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_1_i11 Distributor_post_1_i11 at *; simp_all; done)
  | (simp_all [Distributor_pre_1_i11, Distributor_post_1_i11, L0_1_i11.Spec, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_pre_Distributor_2_1_1_i1 : ∀ i : L0_2_1_1_i1.Input, L0_2_1_1_i1.Spec.pre i → Distributor_pre_2_1_1_i1 i := by
  intros
  first
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_2_1_1_i1 Distributor_post_2_1_1_i1 at *; simp_all; done)
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_post_Distributor_2_1_1_i1 : ∀ (i : L0_2_1_1_i1.Input) (o : L0_2_1_1_i1.Output), L0_2_1_1_i1.Spec.pre i → Distributor_post_2_1_1_i1 i o → L0_2_1_1_i1.Spec.post i o := by
  intros
  first
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_2_1_1_i1 Distributor_post_2_1_1_i1 at *; simp_all; done)
  | (simp_all [Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, L0_2_1_1_i1.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_pre_Distributor_design_constraints_i3 : ∀ i : L0_design_constraints_i3.Input, L0_design_constraints_i3.Spec.pre i → Distributor_pre_design_constraints_i3 i := by
  intros
  first
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_design_constraints_i3 Distributor_post_design_constraints_i3 at *; simp_all; done)
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_post_Distributor_design_constraints_i3 : ∀ (i : L0_design_constraints_i3.Input) (o : L0_design_constraints_i3.Output), L0_design_constraints_i3.Spec.pre i → Distributor_post_design_constraints_i3 i o → L0_design_constraints_i3.Spec.post i o := by
  intros
  first
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_design_constraints_i3 Distributor_post_design_constraints_i3 at *; simp_all; done)
  | (simp_all [Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, L0_design_constraints_i3.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_pre_Distributor_design_constraints_i9 : ∀ i : L0_design_constraints_i9.Input, L0_design_constraints_i9.Spec.pre i → Distributor_pre_design_constraints_i9 i := by
  intros
  first
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_design_constraints_i9 Distributor_post_design_constraints_i9 at *; simp_all; done)
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_post_Distributor_design_constraints_i9 : ∀ (i : L0_design_constraints_i9.Input) (o : L0_design_constraints_i9.Output), L0_design_constraints_i9.Spec.pre i → Distributor_post_design_constraints_i9 i o → L0_design_constraints_i9.Spec.post i o := by
  intros
  first
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_design_constraints_i9 Distributor_post_design_constraints_i9 at *; simp_all; done)
  | (simp_all [Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, L0_design_constraints_i9.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_pre_Distributor_design_constraints_s2 : ∀ i : L0_design_constraints_s2.Input, L0_design_constraints_s2.Spec.pre i → Distributor_pre_design_constraints_s2 i := by
  intros
  first
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_design_constraints_s2 Distributor_post_design_constraints_s2 at *; simp_all; done)
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_post_Distributor_design_constraints_s2 : ∀ (i : L0_design_constraints_s2.Input) (o : L0_design_constraints_s2.Output), L0_design_constraints_s2.Spec.pre i → Distributor_post_design_constraints_s2 i o → L0_design_constraints_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_design_constraints_s2 Distributor_post_design_constraints_s2 at *; simp_all; done)
  | (simp_all [Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, L0_design_constraints_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_i_s2, Distributor_post_i_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_pre_Distributor_i_s2 : ∀ i : L0_i_s2.Input, L0_i_s2.Spec.pre i → Distributor_pre_i_s2 i := by
  intros
  first
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_i_s2 Distributor_post_i_s2 at *; simp_all; done)
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_post_Distributor_i_s2 : ∀ (i : L0_i_s2.Input) (o : L0_i_s2.Output), L0_i_s2.Spec.pre i → Distributor_post_i_s2 i o → L0_i_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; done)
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; omega)
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; decide)
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5]; grind)
  | (unfold Distributor_pre_i_s2 Distributor_post_i_s2 at *; simp_all; done)
  | (simp_all [Distributor_pre_i_s2, Distributor_post_i_s2, L0_i_s2.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_iii_i5, Distributor_post_iii_i5])

theorem trace_pre_Distributor_iii_i5 : ∀ i : L0_iii_i5.Input, L0_iii_i5.Spec.pre i → Distributor_pre_iii_i5 i := by
  intros
  first
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2]; done)
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2]; omega)
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2]; decide)
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2]; grind)
  | (unfold Distributor_pre_iii_i5 Distributor_post_iii_i5 at *; simp_all; done)
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2])

theorem trace_post_Distributor_iii_i5 : ∀ (i : L0_iii_i5.Input) (o : L0_iii_i5.Output), L0_iii_i5.Spec.pre i → Distributor_post_iii_i5 i o → L0_iii_i5.Spec.post i o := by
  intros
  first
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2]; done)
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2]; omega)
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2]; decide)
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2]; grind)
  | (unfold Distributor_pre_iii_i5 Distributor_post_iii_i5 at *; simp_all; done)
  | (simp_all [Distributor_pre_iii_i5, Distributor_post_iii_i5, L0_iii_i5.Spec, Distributor_pre_1_i11, Distributor_post_1_i11, Distributor_pre_2_1_1_i1, Distributor_post_2_1_1_i1, Distributor_pre_design_constraints_i3, Distributor_post_design_constraints_i3, Distributor_pre_design_constraints_i9, Distributor_post_design_constraints_i9, Distributor_pre_design_constraints_s2, Distributor_post_design_constraints_s2, Distributor_pre_i_s2, Distributor_post_i_s2])

-- ===== component Claim =====

def Claim_pre_2_1_1_i11 (i : L0_2_1_1_i11.Input) : Prop := i.claims.Nodup
def Claim_post_2_1_1_i11 (i : L0_2_1_1_i11.Input) (o : L0_2_1_1_i11.Output) : Prop := 
  (o.processedClaims.length ≤ i.claims.length) ∧
  (o.newBatch = i.batch + 1) ∧
  (o.processedClaims.length > 0 →
   ∃ c ∈ o.processedClaims, ∃ vspClaim ∈ i.claims, vspClaim = c) ∧
  (o.processedClaims.length = 0 →
   ∀ c ∈ i.claims, o.processedClaims.contains c → False)

def Claim_pre_2_1_1_i12 (i : L0_2_1_1_i12.Input) : Prop := i.reportType = "BiMonth" ∨ i.reportType = "Monthly" ∧ i.financialData.Nodup ∧ i.medicalData.Nodup
def Claim_post_2_1_1_i12 (i : L0_2_1_1_i12.Input) (o : L0_2_1_1_i12.Output) : Prop := o.sentToMSIU = true ∧ (o.reportType = i.reportType ∧ o.financialData = i.financialData ∧ o.medicalData = i.medicalData)

def Claim_pre_design_constraints_i17 (i : L0_design_constraints_i17.Input) : Prop := i.claim.status ≠ "Accepted"
def Claim_post_design_constraints_i17 (i : L0_design_constraints_i17.Input) (o : L0_design_constraints_i17.Output) : Prop := 
  (o.status = "Rejection" ∨ o.status = "Quarantine") ↔ 
  (i.claim.status = "Rejection" ∨ i.claim.status = "Quarantine") ∧ 
  (o.status = "Rejection" → o.reason = i.claim.reason) ∧ 
  (o.status = "Quarantine" → o.reason = i.claim.reason) ∧ 
  o.mandatoryInfo = i.claim.mandatoryInfo ∧ 
  o.data = i.claim.data

def Claim_pre_iv_s3 (i : L0_iv_s3.Input) : Prop := i.isRejection = true
def Claim_post_iv_s3 (i : L0_iv_s3.Input) (o : L0_iv_s3.Output) : Prop := 
  (o.claim.status = "Rejected" ↔ i.isRejection) ∧
  (o.sendingBack = true ↔ i.isRejection)

-- harness fallback for 3./S2 (trace `post` not proved): its contract is its L0 spec
def Claim_pre_3_s2 (i : L0_3_s2.Input) : Prop := L0_3_s2.Spec.pre i
def Claim_post_3_s2 (i : L0_3_s2.Input) (o : L0_3_s2.Output) : Prop := L0_3_s2.Spec.post i o

/-- Component Claim: owns 2.1.1/I11, 2.1.1/I12, 3./S2, Design Constraints/I17, iv/S3. -/
def ClaimContract : Contract ClaimSysMsg ClaimSysMsg where
  pre := fun m => match m with
    | .req_1_i11 i => L0_1_i11.Spec.pre i
    | .req_2_1_1_i1 i => L0_2_1_1_i1.Spec.pre i
    | .req_2_1_1_i11 i => Claim_pre_2_1_1_i11 i
    | .req_2_1_1_i12 i => Claim_pre_2_1_1_i12 i
    | .req_3_s2 i => Claim_pre_3_s2 i
    | .req_assumptions_i2_2 i => L0_assumptions_i2_2.Spec.pre i
    | .req_design_constraints_i17 i => Claim_pre_design_constraints_i17 i
    | .req_design_constraints_i3 i => L0_design_constraints_i3.Spec.pre i
    | .req_design_constraints_i9 i => L0_design_constraints_i9.Spec.pre i
    | .req_design_constraints_s2 i => L0_design_constraints_s2.Spec.pre i
    | .req_design_constraints_s2_6 i => L0_design_constraints_s2_6.Spec.pre i
    | .req_i_s2 i => L0_i_s2.Spec.pre i
    | .req_iii_i5 i => L0_iii_i5.Spec.pre i
    | .req_iv_s3 i => Claim_pre_iv_s3 i
    | _ => True
  post := fun m m' => match m with
    | .req_2_1_1_i11 i => ∃ o, m' = .res_2_1_1_i11 o ∧ Claim_post_2_1_1_i11 i o
    | .req_2_1_1_i12 i => ∃ o, m' = .res_2_1_1_i12 o ∧ Claim_post_2_1_1_i12 i o
    | .req_3_s2 i => ∃ o, m' = .res_3_s2 o ∧ Claim_post_3_s2 i o
    | .req_design_constraints_i17 i => ∃ o, m' = .res_design_constraints_i17 o ∧ Claim_post_design_constraints_i17 i o
    | .req_iv_s3 i => ∃ o, m' = .res_iv_s3 o ∧ Claim_post_iv_s3 i o
    | _ => m' = m

theorem trace_pre_Claim_2_1_1_i11 : ∀ i : L0_2_1_1_i11.Input, L0_2_1_1_i11.Spec.pre i → Claim_pre_2_1_1_i11 i := by
  intros
  first
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; done)
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; omega)
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; decide)
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; grind)
  | (unfold Claim_pre_2_1_1_i11 Claim_post_2_1_1_i11 at *; simp_all; done)
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2])

theorem trace_post_Claim_2_1_1_i11 : ∀ (i : L0_2_1_1_i11.Input) (o : L0_2_1_1_i11.Output), L0_2_1_1_i11.Spec.pre i → Claim_post_2_1_1_i11 i o → L0_2_1_1_i11.Spec.post i o := by
  intros
  first
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; done)
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; omega)
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; decide)
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; grind)
  | (unfold Claim_pre_2_1_1_i11 Claim_post_2_1_1_i11 at *; simp_all; done)
  | (simp_all [Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, L0_2_1_1_i11.Spec, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2])

theorem trace_pre_Claim_2_1_1_i12 : ∀ i : L0_2_1_1_i12.Input, L0_2_1_1_i12.Spec.pre i → Claim_pre_2_1_1_i12 i := by
  intros
  first
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; done)
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; omega)
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; decide)
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; grind)
  | (unfold Claim_pre_2_1_1_i12 Claim_post_2_1_1_i12 at *; simp_all; done)
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2])

theorem trace_post_Claim_2_1_1_i12 : ∀ (i : L0_2_1_1_i12.Input) (o : L0_2_1_1_i12.Output), L0_2_1_1_i12.Spec.pre i → Claim_post_2_1_1_i12 i o → L0_2_1_1_i12.Spec.post i o := by
  intros
  first
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; done)
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; omega)
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; decide)
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; grind)
  | (unfold Claim_pre_2_1_1_i12 Claim_post_2_1_1_i12 at *; simp_all; done)
  | (simp_all [Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, L0_2_1_1_i12.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2])

theorem trace_pre_Claim_3_s2 : ∀ i : L0_3_s2.Input, L0_3_s2.Spec.pre i → Claim_pre_3_s2 i := by
  intro i h
  exact h

theorem trace_post_Claim_3_s2 : ∀ (i : L0_3_s2.Input) (o : L0_3_s2.Output), L0_3_s2.Spec.pre i → Claim_post_3_s2 i o → L0_3_s2.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Claim_design_constraints_i17 : ∀ i : L0_design_constraints_i17.Input, L0_design_constraints_i17.Spec.pre i → Claim_pre_design_constraints_i17 i := by
  intros
  first
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; done)
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; omega)
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; decide)
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; grind)
  | (unfold Claim_pre_design_constraints_i17 Claim_post_design_constraints_i17 at *; simp_all; done)
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2])

theorem trace_post_Claim_design_constraints_i17 : ∀ (i : L0_design_constraints_i17.Input) (o : L0_design_constraints_i17.Output), L0_design_constraints_i17.Spec.pre i → Claim_post_design_constraints_i17 i o → L0_design_constraints_i17.Spec.post i o := by
  intros
  first
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; done)
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; omega)
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; decide)
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2]; grind)
  | (unfold Claim_pre_design_constraints_i17 Claim_post_design_constraints_i17 at *; simp_all; done)
  | (simp_all [Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, L0_design_constraints_i17.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_iv_s3, Claim_post_iv_s3, Claim_pre_3_s2, Claim_post_3_s2])

theorem trace_pre_Claim_iv_s3 : ∀ i : L0_iv_s3.Input, L0_iv_s3.Spec.pre i → Claim_pre_iv_s3 i := by
  intros
  first
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2]; done)
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2]; omega)
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2]; decide)
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2]; grind)
  | (unfold Claim_pre_iv_s3 Claim_post_iv_s3 at *; simp_all; done)
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2])

theorem trace_post_Claim_iv_s3 : ∀ (i : L0_iv_s3.Input) (o : L0_iv_s3.Output), L0_iv_s3.Spec.pre i → Claim_post_iv_s3 i o → L0_iv_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2]; done)
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2]; omega)
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2]; decide)
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2]; grind)
  | (unfold Claim_pre_iv_s3 Claim_post_iv_s3 at *; simp_all; done)
  | (simp_all [Claim_pre_iv_s3, Claim_post_iv_s3, L0_iv_s3.Spec, Claim_pre_2_1_1_i11, Claim_post_2_1_1_i11, Claim_pre_2_1_1_i12, Claim_post_2_1_1_i12, Claim_pre_design_constraints_i17, Claim_post_design_constraints_i17, Claim_pre_3_s2, Claim_post_3_s2])

-- ===== component Amount =====

def Amount_pre_assumptions_i2_2 (i : L0_assumptions_i2_2.Input) : Prop := i.userAction ≠ "edit" ∧ i.userAction ≠ "delete"
def Amount_post_assumptions_i2_2 (i : L0_assumptions_i2_2.Input) (o : L0_assumptions_i2_2.Output) : Prop := o.treatments = i.treatments

def Amount_pre_design_constraints_s2_6 (i : L0_design_constraints_s2_6.Input) : Prop := i.claims.Nodup ∧ 0 < i.maxAmount
def Amount_post_design_constraints_s2_6 (i : L0_design_constraints_s2_6.Input) (o : L0_design_constraints_s2_6.Output) : Prop := 
  (o.accepted = true ↔ 
    ∃ c ∈ i.claims, c.amount ≤ i.maxAmount) ∧
  (o.accepted = false → 
    o.message = "All claims exceed the maximum amount.")

/-- Component Amount: owns Assumptions/I2#2, Design Constraints/S2#6. -/
def AmountContract : Contract ClaimSysMsg ClaimSysMsg where
  pre := fun m => match m with
    | .req_1_i11 i => L0_1_i11.Spec.pre i
    | .req_2_1_1_i1 i => L0_2_1_1_i1.Spec.pre i
    | .req_2_1_1_i11 i => L0_2_1_1_i11.Spec.pre i
    | .req_2_1_1_i12 i => L0_2_1_1_i12.Spec.pre i
    | .req_3_s2 i => L0_3_s2.Spec.pre i
    | .req_assumptions_i2_2 i => Amount_pre_assumptions_i2_2 i
    | .req_design_constraints_i17 i => L0_design_constraints_i17.Spec.pre i
    | .req_design_constraints_i3 i => L0_design_constraints_i3.Spec.pre i
    | .req_design_constraints_i9 i => L0_design_constraints_i9.Spec.pre i
    | .req_design_constraints_s2 i => L0_design_constraints_s2.Spec.pre i
    | .req_design_constraints_s2_6 i => Amount_pre_design_constraints_s2_6 i
    | .req_i_s2 i => L0_i_s2.Spec.pre i
    | .req_iii_i5 i => L0_iii_i5.Spec.pre i
    | .req_iv_s3 i => L0_iv_s3.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_assumptions_i2_2 i => ∃ o, m' = .res_assumptions_i2_2 o ∧ Amount_post_assumptions_i2_2 i o
    | .req_design_constraints_s2_6 i => ∃ o, m' = .res_design_constraints_s2_6 o ∧ Amount_post_design_constraints_s2_6 i o
    | _ => m' = m

theorem trace_pre_Amount_assumptions_i2_2 : ∀ i : L0_assumptions_i2_2.Input, L0_assumptions_i2_2.Spec.pre i → Amount_pre_assumptions_i2_2 i := by
  intros
  first
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6]; done)
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6]; omega)
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6]; decide)
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6]; grind)
  | (unfold Amount_pre_assumptions_i2_2 Amount_post_assumptions_i2_2 at *; simp_all; done)
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6])

theorem trace_post_Amount_assumptions_i2_2 : ∀ (i : L0_assumptions_i2_2.Input) (o : L0_assumptions_i2_2.Output), L0_assumptions_i2_2.Spec.pre i → Amount_post_assumptions_i2_2 i o → L0_assumptions_i2_2.Spec.post i o := by
  intros
  first
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6]; done)
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6]; omega)
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6]; decide)
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6]; grind)
  | (unfold Amount_pre_assumptions_i2_2 Amount_post_assumptions_i2_2 at *; simp_all; done)
  | (simp_all [Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2, L0_assumptions_i2_2.Spec, Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6])

theorem trace_pre_Amount_design_constraints_s2_6 : ∀ i : L0_design_constraints_s2_6.Input, L0_design_constraints_s2_6.Spec.pre i → Amount_pre_design_constraints_s2_6 i := by
  intros
  first
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2]; done)
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2]; omega)
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2]; decide)
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2]; grind)
  | (unfold Amount_pre_design_constraints_s2_6 Amount_post_design_constraints_s2_6 at *; simp_all; done)
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2])

theorem trace_post_Amount_design_constraints_s2_6 : ∀ (i : L0_design_constraints_s2_6.Input) (o : L0_design_constraints_s2_6.Output), L0_design_constraints_s2_6.Spec.pre i → Amount_post_design_constraints_s2_6 i o → L0_design_constraints_s2_6.Spec.post i o := by
  intros
  first
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2]; done)
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2]; omega)
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2]; decide)
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2]; grind)
  | (unfold Amount_pre_design_constraints_s2_6 Amount_post_design_constraints_s2_6 at *; simp_all; done)
  | (simp_all [Amount_pre_design_constraints_s2_6, Amount_post_design_constraints_s2_6, L0_design_constraints_s2_6.Spec, Amount_pre_assumptions_i2_2, Amount_post_assumptions_i2_2])

theorem po1_Distributor_Claim : Contract.Compatible DistributorContract ClaimContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_i11 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_1_i11 o => cases hpost; exact trivial
  | req_2_1_1_i1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_1_1_i1 o => cases hpost; exact trivial
  | req_2_1_1_i11 i => cases hpost; exact trace_pre_Claim_2_1_1_i11 i hpre
  | res_2_1_1_i11 o => cases hpost; exact trivial
  | req_2_1_1_i12 i => cases hpost; exact trace_pre_Claim_2_1_1_i12 i hpre
  | res_2_1_1_i12 o => cases hpost; exact trivial
  | req_3_s2 i => cases hpost; exact trace_pre_Claim_3_s2 i hpre
  | res_3_s2 o => cases hpost; exact trivial
  | req_assumptions_i2_2 i => cases hpost; exact hpre
  | res_assumptions_i2_2 o => cases hpost; exact trivial
  | req_design_constraints_i17 i => cases hpost; exact trace_pre_Claim_design_constraints_i17 i hpre
  | res_design_constraints_i17 o => cases hpost; exact trivial
  | req_design_constraints_i3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_design_constraints_i3 o => cases hpost; exact trivial
  | req_design_constraints_i9 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_design_constraints_i9 o => cases hpost; exact trivial
  | req_design_constraints_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_design_constraints_s2 o => cases hpost; exact trivial
  | req_design_constraints_s2_6 i => cases hpost; exact hpre
  | res_design_constraints_s2_6 o => cases hpost; exact trivial
  | req_i_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_i_s2 o => cases hpost; exact trivial
  | req_iii_i5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_iii_i5 o => cases hpost; exact trivial
  | req_iv_s3 i => cases hpost; exact trace_pre_Claim_iv_s3 i hpre
  | res_iv_s3 o => cases hpost; exact trivial

theorem po1_Claim_Amount : Contract.Compatible ClaimContract AmountContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_i11 i => cases hpost; exact hpre
  | res_1_i11 o => cases hpost; exact trivial
  | req_2_1_1_i1 i => cases hpost; exact hpre
  | res_2_1_1_i1 o => cases hpost; exact trivial
  | req_2_1_1_i11 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_1_1_i11 o => cases hpost; exact trivial
  | req_2_1_1_i12 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_1_1_i12 o => cases hpost; exact trivial
  | req_3_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_s2 o => cases hpost; exact trivial
  | req_assumptions_i2_2 i => cases hpost; exact trace_pre_Amount_assumptions_i2_2 i hpre
  | res_assumptions_i2_2 o => cases hpost; exact trivial
  | req_design_constraints_i17 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_design_constraints_i17 o => cases hpost; exact trivial
  | req_design_constraints_i3 i => cases hpost; exact hpre
  | res_design_constraints_i3 o => cases hpost; exact trivial
  | req_design_constraints_i9 i => cases hpost; exact hpre
  | res_design_constraints_i9 o => cases hpost; exact trivial
  | req_design_constraints_s2 i => cases hpost; exact hpre
  | res_design_constraints_s2 o => cases hpost; exact trivial
  | req_design_constraints_s2_6 i => cases hpost; exact trace_pre_Amount_design_constraints_s2_6 i hpre
  | res_design_constraints_s2_6 o => cases hpost; exact trivial
  | req_i_s2 i => cases hpost; exact hpre
  | res_i_s2 o => cases hpost; exact trivial
  | req_iii_i5 i => cases hpost; exact hpre
  | res_iii_i5 o => cases hpost; exact trivial
  | req_iv_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_iv_s3 o => cases hpost; exact trivial

theorem po2_ClaimSys : Contract.Refines (((DistributorContract).seq ClaimContract).seq AmountContract) ClaimSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_1_i11 i => exact trace_pre_Distributor_1_i11 i h
    | res_1_i11 o => cases h
    | req_2_1_1_i1 i => exact trace_pre_Distributor_2_1_1_i1 i h
    | res_2_1_1_i1 o => cases h
    | req_2_1_1_i11 i => exact h
    | res_2_1_1_i11 o => cases h
    | req_2_1_1_i12 i => exact h
    | res_2_1_1_i12 o => cases h
    | req_3_s2 i => exact h
    | res_3_s2 o => cases h
    | req_assumptions_i2_2 i => exact h
    | res_assumptions_i2_2 o => cases h
    | req_design_constraints_i17 i => exact h
    | res_design_constraints_i17 o => cases h
    | req_design_constraints_i3 i => exact trace_pre_Distributor_design_constraints_i3 i h
    | res_design_constraints_i3 o => cases h
    | req_design_constraints_i9 i => exact trace_pre_Distributor_design_constraints_i9 i h
    | res_design_constraints_i9 o => cases h
    | req_design_constraints_s2 i => exact trace_pre_Distributor_design_constraints_s2 i h
    | res_design_constraints_s2 o => cases h
    | req_design_constraints_s2_6 i => exact h
    | res_design_constraints_s2_6 o => cases h
    | req_i_s2 i => exact trace_pre_Distributor_i_s2 i h
    | res_i_s2 o => cases h
    | req_iii_i5 i => exact trace_pre_Distributor_iii_i5 i h
    | res_iii_i5 o => cases h
    | req_iv_s3 i => exact h
    | res_iv_s3 o => cases h
  · intro m z hpre h
    obtain ⟨y2, ⟨y1, h1, h2⟩, h3⟩ := h
    cases m with
    | req_1_i11 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Distributor_1_i11 i o hpre h1⟩
    | res_1_i11 o => cases hpre
    | req_2_1_1_i1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Distributor_2_1_1_i1 i o hpre h1⟩
    | res_2_1_1_i1 o => cases hpre
    | req_2_1_1_i11 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Claim_2_1_1_i11 i o hpre h2⟩
    | res_2_1_1_i11 o => cases hpre
    | req_2_1_1_i12 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Claim_2_1_1_i12 i o hpre h2⟩
    | res_2_1_1_i12 o => cases hpre
    | req_3_s2 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Claim_3_s2 i o hpre h2⟩
    | res_3_s2 o => cases hpre
    | req_assumptions_i2_2 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3
      exact Exists.intro _ ⟨rfl, trace_post_Amount_assumptions_i2_2 i o hpre h3⟩
    | res_assumptions_i2_2 o => cases hpre
    | req_design_constraints_i17 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Claim_design_constraints_i17 i o hpre h2⟩
    | res_design_constraints_i17 o => cases hpre
    | req_design_constraints_i3 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Distributor_design_constraints_i3 i o hpre h1⟩
    | res_design_constraints_i3 o => cases hpre
    | req_design_constraints_i9 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Distributor_design_constraints_i9 i o hpre h1⟩
    | res_design_constraints_i9 o => cases hpre
    | req_design_constraints_s2 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Distributor_design_constraints_s2 i o hpre h1⟩
    | res_design_constraints_s2 o => cases hpre
    | req_design_constraints_s2_6 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3
      exact Exists.intro _ ⟨rfl, trace_post_Amount_design_constraints_s2_6 i o hpre h3⟩
    | res_design_constraints_s2_6 o => cases hpre
    | req_i_s2 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Distributor_i_s2 i o hpre h1⟩
    | res_i_s2 o => cases hpre
    | req_iii_i5 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Distributor_iii_i5 i o hpre h1⟩
    | res_iii_i5 o => cases hpre
    | req_iv_s3 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Claim_iv_s3 i o hpre h2⟩
    | res_iv_s3 o => cases hpre

theorem system_sound_ClaimSys {f1 : ClaimSysMsg → ClaimSysMsg} {f2 : ClaimSysMsg → ClaimSysMsg} {f3 : ClaimSysMsg → ClaimSysMsg}
    (h1 : DistributorContract.Satisfies f1)
    (h2 : ClaimContract.Satisfies f2)
    (h3 : AmountContract.Satisfies f3) :
    ClaimSysSystemSpec.Satisfies (f3 ∘ (f2 ∘ f1)) :=
  Contract.system_sound (Contract.compat_seq po1_Distributor_Claim po1_Claim_Amount) po2_ClaimSys (Contract.seq_sound po1_Distributor_Claim h1 h2) h3
