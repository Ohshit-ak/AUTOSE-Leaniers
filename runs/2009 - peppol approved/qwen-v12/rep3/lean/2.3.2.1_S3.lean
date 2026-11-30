import ContractForge
open ContractForge

-- 2.3.2.1/S3: Sensitive economic operator data must initially be provided by an economic operator (e.g. company registration number, VAT number, social insurance number of the company etc.) in order to create an account and to start any VCD packaging service.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  registrationNumber : String
  vatNumber          : String
  socialInsuranceNumber : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  accountCreated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registrationNumber ≠ "" ∧ i.vatNumber ≠ "" ∧ i.socialInsuranceNumber ≠ ""
  post := fun i o => (o.accepted = true ∧ o.accountCreated = true) ↔
                     (i.registrationNumber ≠ "" ∧ i.vatNumber ≠ "" ∧ i.socialInsuranceNumber ≠ "")

example : Spec.pre { registrationNumber := "123456789", vatNumber := "987654321", socialInsuranceNumber := "999999999" } ∧
          Spec.post { registrationNumber := "123456789", vatNumber := "987654321", socialInsuranceNumber := "999999999" }
                    { accepted := true, accountCreated := true } := by
  unfold Spec; decide
