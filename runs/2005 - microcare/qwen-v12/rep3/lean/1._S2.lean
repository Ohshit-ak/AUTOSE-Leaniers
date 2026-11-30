import ContractForge
open ContractForge

-- 1./S2: The created unique numbers are then printed out in the form of bar-codes, which will complement (or stuck on the voucher) the voucher.
-- compiles: True · rejects_bad_example: True · checked: True

structure Voucher where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  voucherNumber : Nat
  deriving DecidableEq, Repr

structure Output where
  barcodePrinted : Bool
  voucher        : Voucher
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.voucherNumber > 0
  post := fun i o => o.barcodePrinted = true ∧
                     o.voucher.number = i.voucherNumber

example : Spec.pre { voucherNumber := 12345 } ∧
          Spec.post { voucherNumber := 12345 }
                     { barcodePrinted := true, voucher := { number := 12345 } } := by
  unfold Spec; decide
