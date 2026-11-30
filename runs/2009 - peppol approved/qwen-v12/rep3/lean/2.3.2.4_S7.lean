import ContractForge
open ContractForge

-- 2.3.2.4/S7: Economic operator data is data that can initially be provided by an economic operator (e.g. company registration number, VAT number, social insurance number of the company etc.) to start the VCD packaging service.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  registrationNumber : String
  vatNumber          : String
  socialInsuranceNumber : String
  allFieldsProvided : Bool
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 
    i.registrationNumber ≠ "" ∧
    i.vatNumber ≠ "" ∧
    i.socialInsuranceNumber ≠ ""
  post := fun i o => 
    o.accepted = true ↔
    i.allFieldsProvided ∧
    (i.registrationNumber ≠ "" ∧
     i.vatNumber ≠ "" ∧
     i.socialInsuranceNumber ≠ "")

example : Spec.pre { registrationNumber := "123456789", vatNumber := "DE123456789", socialInsuranceNumber := "123456789", allFieldsProvided := true } ∧
          Spec.post { registrationNumber := "123456789", vatNumber := "DE123456789", socialInsuranceNumber := "123456789", allFieldsProvided := true }
                    { accepted := true } := by
  unfold Spec; decide

example : Spec.pre { registrationNumber := "1234567890", vatNumber := "DE123456789", socialInsuranceNumber := "123456789", allFieldsProvided := false } ∧
          Spec.post { registrationNumber := "1234567890", vatNumber := "DE123456789", socialInsuranceNumber := "123456789", allFieldsProvided := false }
                    { accepted := false } := by
  unfold Spec; decide
