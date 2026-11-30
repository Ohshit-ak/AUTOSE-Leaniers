import ContractForge
open ContractForge

-- 3.12.1/S1: System documentation shall be developed as part of the TCS program and will follow MIL-STD-498 for format. [SSS427] The documentation developed shall contain sufficient level of detail to identify the functional, operational and design requirements of the TCS. [SSS428] The documentation shall contain sufficient technical detail to define the hardware and software design implemented to satisfy the system requirements. [SSS429] The TCS documentation shall include: [SSS430]
-- compiles: True · rejects_bad_example: True · checked: True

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
