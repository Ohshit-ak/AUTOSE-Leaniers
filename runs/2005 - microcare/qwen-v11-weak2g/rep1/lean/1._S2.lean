import ContractForge
open ContractForge

-- 1./S2: The created unique numbers are then printed out in the form of bar-codes, which will complement (or stuck on the voucher) the voucher.
-- compiles: True · rejects_bad_example: True · checked: True

structure Voucher where
  number : Nat
  barCode : String
  deriving DecidableEq, Repr

structure Input where
  number : Nat
  deriving DecidableEq, Repr

structure Output where
  voucher : Voucher
  printed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.number > 0
  post := fun i o => o.printed = true ∧
                     o.voucher.number = i.number ∧
                     o.voucher.barCode.length = 13 ∧
                     o.voucher.barCode.toList.all (fun c => c == '1' ∨ c == '0') = true

example : Spec.pre { number := 12345 } ∧
          Spec.post { number := 12345 }
                     { voucher := { number := 12345, barCode := "1100111001001" }, printed := true } := by
  unfold Spec; decide
