import ContractForge
open ContractForge

-- 1./I7: Additionally the provision for validity date check for the period of vouchers to be used in the program is provided. This validity date can be amended or altered at the system level ONLY by the authorized user
-- compiles: False · rejects_bad_example: None · checked: False

structure Voucher where
  code    : String
  amount  : Nat
  validTo : Date
  deriving DecidableEq, Repr

structure Input where
  vouchers : List Voucher
  validTo  : Date
  authorized : Bool
  deriving DecidableEq, Repr

structure Output where
  vouchers : List Voucher
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorized
  post := fun i o => o.vouchers.length = i.vouchers.length ∧
                     ∀ v ∈ o.vouchers, v.validTo = i.validTo ∧
                     (v ∈ i.vouchers → v.validTo = i.validTo)

example : Spec.pre { vouchers := [{ code := "V1", amount := 100, validTo := Date.ofYmd 2023 12 31 }],
                     validTo := Date.ofYmd 2023 12 31, authorized := true } ∧
          Spec.post { vouchers := [{ code := "V1", amount := 100, validTo := Date.ofYmd 2023 12 31 }],
                      validTo := Date.ofYmd 2023 12 31 }
                    { vouchers := [{ code := "V1", amount := 100, validTo := Date.ofYmd 2023 12 31 }] } := by
  unfold Spec; decide
