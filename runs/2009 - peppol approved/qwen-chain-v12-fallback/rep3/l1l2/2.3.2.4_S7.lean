import ContractForge
open ContractForge

-- 2.3.2.4/S7: Economic operator data is data that can initially be provided by an economic operator (e.g. company registration number, VAT number, social insurance number of the company etc.) to start the VCD packaging service.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (x.allFieldsProvided ∧
    (x.registrationNumber ≠ "" ∧
     x.vatNumber ≠ "" ∧
     x.socialInsuranceNumber ≠ "")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
