import ContractForge
open ContractForge

-- 3.15/S3: Support for the TCS shall be in accordance with the Integrated Logistical Support Plan (ILSP) and the maintenance concepts and policies of the individual Services. [SSS504] All TCS Operator Manuals and Technical Manuals shall be verified and validated prior to initial operational test. [SSS529] TCS transport and storage containers shall be reusable and enable the operators to set-up equipment within the established timelines in their ORDs. [SSS505] The TCS shall adhere to DoD regulations and policy governing military standards for logistics, Petroleum, Oil and Lubricants (POL), Test, Measurement, and Diagnostic Equipment (TMDE), tools, and other support items. [SSS506] Standard tools, TMDE, repair parts, and lubricants shall be used to maintain the TCS.

-- L0 spec

structure Input where
  ilspPlan     : String
  maintenancePolicies : List String
  manuals      : List String
  transportContainers : Nat
  storageContainers : Nat
  ords        : List String
  deriving DecidableEq, Repr

structure Output where
  validated   : Bool
  containers  : Nat
  setupTimelines : Bool
  adheresDoD : Bool
  toolsUsed   : Bool
  tmdeUsed    : Bool
  lubricantsUsed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ilspPlan ≠ "" ∧ i.maintenancePolicies.Nodup ∧ i.manuals.Nodup
  post := fun i o => 
    (o.validated = true ↔ 
      i.ilspPlan = "ILSP" ∧
      i.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      i.transportContainers ≥ 1 ∧
      i.storageContainers ≥ 1) ∧
    (o.containers = i.transportContainers + i.storageContainers) ∧
    (o.setupTimelines = true ↔ 
      i.ords.all (fun o => o = "timelines established")) ∧
    (o.adheresDoD = true ↔ 
      i.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      i.transportContainers ≥ 1 ∧
      i.storageContainers ≥ 1) ∧
    (o.toolsUsed = true ↔ 
      i.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      i.transportContainers ≥ 1 ∧
      i.storageContainers ≥ 1) ∧
    (o.tmdeUsed = true ↔ 
      i.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      i.transportContainers ≥ 1 ∧
      i.storageContainers ≥ 1) ∧
    (o.lubricantsUsed = true ↔ 
      i.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      i.transportContainers ≥ 1 ∧
      i.storageContainers ≥ 1)

example : Spec.pre { ilspPlan := "ILSP", maintenancePolicies := ["P1", "P2"], manuals := [], transportContainers := 2, storageContainers := 3, ords := ["timelines established"] } ∧ Spec.post { ilspPlan := "ILSP", maintenancePolicies := ["P1", "P2"], manuals := [], transportContainers := 2, storageContainers := 3, ords := ["timelines established"] } { validated := true, containers := 5, setupTimelines := true, adheresDoD := true, toolsUsed := true, tmdeUsed := true, lubricantsUsed := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { validated := decide (x.ilspPlan = "ILSP" ∧
      x.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      x.transportContainers ≥ 1 ∧
      x.storageContainers ≥ 1),
    containers := x.transportContainers + x.storageContainers,
    setupTimelines := x.ords.all (fun o => o = "timelines established"),
    adheresDoD := decide (x.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      x.transportContainers ≥ 1 ∧
      x.storageContainers ≥ 1),
    toolsUsed := decide (x.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      x.transportContainers ≥ 1 ∧
      x.storageContainers ≥ 1),
    tmdeUsed := decide (x.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      x.transportContainers ≥ 1 ∧
      x.storageContainers ≥ 1),
    lubricantsUsed := decide (x.manuals.all (fun m => m = "verified" ∨ m = "validated") ∧
      x.transportContainers ≥ 1 ∧
      x.storageContainers ≥ 1) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
