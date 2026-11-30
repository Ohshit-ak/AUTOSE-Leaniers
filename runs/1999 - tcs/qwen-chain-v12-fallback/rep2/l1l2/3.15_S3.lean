import ContractForge
open ContractForge

-- 3.15/S3: Support for the TCS shall be in accordance with the Integrated Logistical Support Plan (ILSP) and the maintenance concepts and policies of the individual Services. [SSS504] All TCS Operator Manuals and Technical Manuals shall be verified and validated prior to initial operational test. [SSS529] TCS transport and storage containers shall be reusable and enable the operators to set-up equipment within the established timelines in their ORDs. [SSS505] The TCS shall adhere to DoD regulations and policy governing military standards for logistics, Petroleum, Oil and Lubricants (POL), Test, Measurement, and Diagnostic Equipment (TMDE), tools, and other support items. [SSS506] Standard tools, TMDE, repair parts, and lubricants shall be used to maintain the TCS.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { manualsVerified := x.manualsVerified,
    transportContainers := x.transportContainers,
    storageContainers := x.storageContainers,
    setupTimelines := x.setupTimelines,
    regulationsAdhered := x.regulationsAdhered,
    toolsStandard := x.toolsStandard,
    tmdeStandard := x.tmdeStandard,
    repairParts := x.repairParts,
    lubricants := x.lubricants }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
