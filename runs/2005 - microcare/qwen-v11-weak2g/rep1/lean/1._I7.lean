import ContractForge
open ContractForge

-- 1./I7: Additionally the provision for validity date check for the period of vouchers to be used in the program is provided. This validity date can be amended or altered at the system level ONLY by the authorized user
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  voucher : String
  validityDate : String
  authorizedUser : String
  deriving DecidableEq, Repr

structure Output where
  voucher : String
  validityDate : String
  authorizedUser : String
  modified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorizedUser ≠ ""
  post := fun i o => o.voucher = i.voucher ∧
                     o.validityDate = i.validityDate ∧
                     o.authorizedUser = i.authorizedUser ∧
                     (o.modified = true ↔
                      i.authorizedUser = o.authorizedUser ∧
                      o.validityDate ≠ i.validityDate)

example : Spec.pre { voucher := "V123", validityDate := "2023-12-31", authorizedUser := "admin" } ∧
          Spec.post { voucher := "V123", validityDate := "2023-12-31", authorizedUser := "admin" }
                    { voucher := "V123", validityDate := "2023-12-31", authorizedUser := "admin", modified := false } := by
  unfold Spec; decide
