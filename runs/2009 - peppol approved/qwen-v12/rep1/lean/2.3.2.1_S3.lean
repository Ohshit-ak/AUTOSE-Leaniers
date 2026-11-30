import ContractForge
open ContractForge

-- 2.3.2.1/S3: Sensitive economic operator data must initially be provided by an economic operator (e.g. company registration number, VAT number, social insurance number of the company etc.) in order to create an account and to start any VCD packaging service.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  companyRegNum  : String
  vatNum         : String
  socialInsNum   : String
  deriving DecidableEq, Repr

structure Output where
  accountCreated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.companyRegNum ≠ "" ∧ i.vatNum ≠ "" ∧ i.socialInsNum ≠ ""
  post := fun i o => o.accountCreated = true

example : Spec.pre { companyRegNum := "123456789", vatNum := "987654321", socialInsNum := "987654321" } ∧
          Spec.post { companyRegNum := "123456789", vatNum := "987654321", socialInsNum := "987654321" }
                     { accountCreated := true } := by
  unfold Spec; decide
