import ContractForge
open ContractForge

-- 2.3.2.1/S3: Sensitive economic operator data must initially be provided by an economic operator (e.g. company registration number, VAT number, social insurance number of the company etc.) in order to create an account and to start any VCD packaging service.

-- L0 spec

structure Input where
  companyRegistrationNumber : String
  vatNumber                 : String
  socialInsuranceNumber     : String
  accountCreationError      : Option String
  deriving DecidableEq, Repr

structure Output where
  accountCreated            : Bool
  accountCreationError      : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.companyRegistrationNumber ≠ "" ∧
                  i.vatNumber ≠ "" ∧
                  i.socialInsuranceNumber ≠ ""
  post := fun i o => (o.accountCreated = true ↔
    o.accountCreationError = none) ∧
    (o.accountCreationError = some "Error" ↔
    i.accountCreationError = some "Error")

example : Spec.pre { companyRegistrationNumber := "123456789", vatNumber := "DE123456789", socialInsuranceNumber := "SI123456789", accountCreationError := none } ∧
          Spec.post { companyRegistrationNumber := "123456789", vatNumber := "DE123456789", socialInsuranceNumber := "SI123456789", accountCreationError := none }
                    { accountCreated := true, accountCreationError := none } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { accountCreated := x.accountCreationError = none,
    accountCreationError := if x.accountCreationError = some "Error" then some "Error" else none }
