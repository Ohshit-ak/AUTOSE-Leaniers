import ContractForge
open ContractForge

-- 2.3.2.4/S7: Economic operator data is data that can initially be provided by an economic operator (e.g. company registration number, VAT number, social insurance number of the company etc.) to start the VCD packaging service.

-- L0 spec

structure Input where
  companyRegNum : String
  vatNum        : String
  socialInsNum  : String
  deriving DecidableEq, Repr

structure Output where
  accepted      : Bool
  message       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.companyRegNum ≠ "" ∨ i.vatNum ≠ "" ∨ i.socialInsNum ≠ ""
  post := fun i o => o.accepted = true ∧
                     (o.message = "Economic operator data accepted." ↔
                      (i.companyRegNum ≠ "" ∨ i.vatNum ≠ "" ∨ i.socialInsNum ≠ ""))

example : Spec.pre { companyRegNum := "123456789", vatNum := "", socialInsNum := "" } ∧
          Spec.post { companyRegNum := "123456789", vatNum := "", socialInsNum := "" }
                    { accepted := true, message := "Economic operator data accepted." } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := true,
    message := if (x.companyRegNum ≠ "" ∨ x.vatNum ≠ "" ∨ x.socialInsNum ≠ "") then "Economic operator data accepted." else "Invalid input data." }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
