import ContractForge
open ContractForge

-- Design Constraints/I3: Once created vouchers will not be edited or deleted but there will be a provision to with-hold any voucher number if the admin team decides to do for any reason.
-- compiles: True · rejects_bad_example: None · checked: True

structure Voucher where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  vouchers : List Voucher
  withheld : List Nat
  deriving DecidableEq, Repr

structure Output where
  vouchers : List Voucher
  withheld : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vouchers.Nodup ∧ i.withheld.Nodup
  post := fun i o => o.vouchers = i.vouchers.filter (fun v => v.number ∉ i.withheld) ∧
                     o.withheld = i.withheld

example : Spec.pre { vouchers := [], withheld := [3] } ∧ Spec.post { vouchers := [], withheld := [3] } { vouchers := [], withheld := [3] } := by
  unfold Spec; decide
