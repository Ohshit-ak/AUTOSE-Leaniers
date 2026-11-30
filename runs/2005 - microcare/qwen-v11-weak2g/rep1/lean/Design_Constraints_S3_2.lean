import ContractForge
open ContractForge

-- Design Constraints/S3#2: On capture of any duplicate name the system will give a warning message to have the duplicate name or to change the name.
-- compiles: False · rejects_bad_example: None · checked: False

structure Voucher where
  name : String
  deriving DecidableEq, Repr

structure Input where
  vouchers : List Voucher
  deriving DecidableEq, Repr

structure Output where
  vouchers : List Voucher
  warning  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.warning = true ↔
    ∃ v1 ∈ i.vouchers, ∃ v2 ∈ i.vouchers, v1 ≠ v2 ∧ v1.name = v2.name) ∧
    o.vouchers.length = i.vouchers.length ∧
    ∀ v ∈ o.vouchers, v ∈ i.vouchers

example : Spec.pre { vouchers := [{ name := "Voucher1" }, { name := "Voucher2" }, { name := "Voucher1" }] } ∧
          Spec.post { vouchers := [{ name := "Voucher1" }, { name := "Voucher2" }, { name := "Voucher1" }],
                      warning := true } := by
  unfold Spec; decide
