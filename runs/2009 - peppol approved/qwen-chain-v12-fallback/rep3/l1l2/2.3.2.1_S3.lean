import ContractForge
open ContractForge

-- 2.3.2.1/S3: Sensitive economic operator data must initially be provided by an economic operator (e.g. company registration number, VAT number, social insurance number of the company etc.) in order to create an account and to start any VCD packaging service.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := true, accountCreated := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
