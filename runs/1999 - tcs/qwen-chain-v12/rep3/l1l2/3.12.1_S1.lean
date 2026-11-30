import ContractForge
open ContractForge

-- 3.12.1/S1: System documentation shall be developed as part of the TCS program and will follow MIL-STD-498 for format. [SSS427] The documentation developed shall contain sufficient level of detail to identify the functional, operational and design requirements of the TCS. [SSS428] The documentation shall contain sufficient technical detail to define the hardware and software design implemented to satisfy the system requirements. [SSS429] The TCS documentation shall include: [SSS430]

-- L0 spec

structure Input where
  functional_requirements : String
  operational_requirements : String
  design_requirements : String
  hardware_details : String
  software_details : String
  deriving DecidableEq, Repr

structure Output where
  documentation : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functional_requirements ≠ "" ∧
                   i.operational_requirements ≠ "" ∧
                   i.design_requirements ≠ "" ∧
                   i.hardware_details ≠ "" ∧
                   i.software_details ≠ ""
  post := fun i o => o.documentation = i.functional_requirements ++ " " ++ i.operational_requirements ++ " " ++ i.design_requirements ++ " " ++ i.hardware_details ++ " " ++ i.software_details

example : Spec.pre { functional_requirements := "F1", operational_requirements := "O1", design_requirements := "D1", hardware_details := "H1", software_details := "S1" } ∧
          Spec.post { functional_requirements := "F1", operational_requirements := "O1", design_requirements := "D1", hardware_details := "H1", software_details := "S1" }
                    { documentation := "F1 O1 D1 H1 S1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { documentation := x.functional_requirements ++ " " ++ x.operational_requirements ++ " " ++ x.design_requirements ++ " " ++ x.hardware_details ++ " " ++ x.software_details }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
