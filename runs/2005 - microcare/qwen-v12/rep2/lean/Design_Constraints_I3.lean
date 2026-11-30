import ContractForge
open ContractForge

-- Design Constraints/I3: Once created vouchers will not be edited or deleted but there will be a provision to with-hold any voucher number if the admin team decides to do for any reason.
-- compiles: True · rejects_bad_example: None · checked: True

structure Voucher where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  vouchers : List Voucher
  withholding : List Nat
  deriving DecidableEq, Repr

structure Output where
  vouchers : List Voucher
  withholding : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.withholding.all (fun n => n < i.vouchers.length)
  post := fun i o => o.vouchers = i.vouchers ∧
                     o.withholding = i.withholding

example : Spec.pre { vouchers := [{ number := 1 }, { number := 2 }, { number := 3 }],
                     withholding := [1] } ∧
          Spec.post { vouchers := [{ number := 1 }, { number := 2 }, { number := 3 }],
                      withholding := [1] }
                    { vouchers := [{ number := 1 }, { number := 2 }, { number := 3 }],
                      withholding := [1] } := by
  unfold Spec; decide
