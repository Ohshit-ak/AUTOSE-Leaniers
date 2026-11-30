import ContractForge
open ContractForge

-- 3.15/S3: Support for the TCS shall be in accordance with the Integrated Logistical Support Plan (ILSP) and the maintenance concepts and policies of the individual Services. [SSS504] All TCS Operator Manuals and Technical Manuals shall be verified and validated prior to initial operational test. [SSS529] TCS transport and storage containers shall be reusable and enable the operators to set-up equipment within the established timelines in their ORDs. [SSS505] The TCS shall adhere to DoD regulations and policy governing military standards for logistics, Petroleum, Oil and Lubricants (POL), Test, Measurement, and Diagnostic Equipment (TMDE), tools, and other support items. [SSS506] Standard tools, TMDE, repair parts, and lubricants shall be used to maintain the TCS.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  manualsVerified : Bool
  transportContainers : Nat
  storageContainers : Nat
  setupTimelines : List String
  regulationsAdhered : Bool
  toolsStandard : Bool
  tmdeStandard : Bool
  repairParts : Nat
  lubricants : Nat
  deriving DecidableEq, Repr

structure Output where
  manualsVerified : Bool
  transportContainers : Nat
  storageContainers : Nat
  setupTimelines : List String
  regulationsAdhered : Bool
  toolsStandard : Bool
  tmdeStandard : Bool
  repairParts : Nat
  lubricants : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 
    i.manualsVerified = true ∧
    0 < i.transportContainers ∧
    0 < i.storageContainers ∧
    i.regulationsAdhered = true ∧
    i.toolsStandard = true ∧
    i.tmdeStandard = true ∧
    0 < i.repairParts ∧
    0 < i.lubricants
  post := fun i o => 
    o.manualsVerified = i.manualsVerified ∧
    o.transportContainers = i.transportContainers ∧
    o.storageContainers = i.storageContainers ∧
    o.setupTimelines = i.setupTimelines ∧
    o.regulationsAdhered = i.regulationsAdhered ∧
    o.toolsStandard = i.toolsStandard ∧
    o.tmdeStandard = i.tmdeStandard ∧
    o.repairParts = i.repairParts ∧
    o.lubricants = i.lubricants

example : Spec.pre { manualsVerified := true, transportContainers := 5, storageContainers := 3,
                     setupTimelines := ["10min", "15min", "20min"], regulationsAdhered := true,
                     toolsStandard := true, tmdeStandard := true, repairParts := 10, lubricants := 20 } ∧
          Spec.post { manualsVerified := true, transportContainers := 5, storageContainers := 3,
                      setupTimelines := ["10min", "15min", "20min"], regulationsAdhered := true,
                      toolsStandard := true, tmdeStandard := true, repairParts := 10, lubricants := 20 }
                    { manualsVerified := true, transportContainers := 5, storageContainers := 3,
                      setupTimelines := ["10min", "15min", "20min"], regulationsAdhered := true,
                      toolsStandard := true, tmdeStandard := true, repairParts := 10, lubricants := 20 } := by
  unfold Spec; decide
