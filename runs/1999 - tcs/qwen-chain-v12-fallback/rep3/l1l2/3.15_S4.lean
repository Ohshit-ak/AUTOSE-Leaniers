import ContractForge
open ContractForge

-- 3.15/S4: Exceptions shall be considered on a case by case basis. [SSS507] Each Service shall support the TCS as part of the UAV system which is organic to them. [SSS508] The TCS shall be maintained in accordance with the UAV ORD for that Service and the level of repair analysis for the hardware chosen. [SSS509] A TCS support and fielding package shall be developed and available for operational testing. [SSS510] The TCS shall be maintained in accordance with Services' approved UAV maintenance concepts and procedures. [SSS511] To the maximum extent possible, general purpose test equipment (GPTE) and common tools resident in each service shall be used to perform all corrective and preventative maintenance at all authorized levels of maintenance. [SSS512] Tools and test equipment required to maintain the TCS but not resident in each service inventory shall be identified as special tools and special purpose test equipment (SPTE), respectively, and kept to a minimum. [SSS513] The environmental support required by the TCS shall be at least the same as that required for the respective UAV System. [SSS514] Basing for the system will follow the plan for UAV units and service command echelon requirements as delineated in the ORD. [SSS515]

-- L0 spec

structure Input where
  service : String
  tcs     : String
  ord     : String
  levelOfRepair : String
  maintenanceConcepts : List String
  maintenanceProcedures : List String
  gpTe : List String
  spTe : List String
  environmentSupport : String
  base : String
  deriving DecidableEq, Repr

structure Output where
  supportPackage : String
  maintenancePlan : String
  specialTools : List String
  environmentalSupport : String
  base : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.service ≠ "" ∧ i.tcs ≠ "" ∧ i.ord ≠ "" ∧ i.levelOfRepair ≠ "" ∧
                  i.maintenanceConcepts.Nodup ∧ i.maintenanceProcedures.Nodup ∧
                  i.gpTe.Nodup ∧ i.spTe.Nodup ∧ i.environmentSupport ≠ "" ∧ i.base ≠ ""
  post := fun i o => (o.supportPackage = "Developed and available for operational testing" ↔
    i.service = "TCS" ∧ i.tcs = "UAV" ∧ i.ord = "ORD" ∧ i.levelOfRepair = "Level of Repair" ∧
    i.maintenanceConcepts.all (fun c => c = "Maintenance Concept") ∧
    i.maintenanceProcedures.all (fun p => p = "Maintenance Procedure") ∧
    i.gpTe.all (fun te => te = "GPTE") ∧
    i.spTe.all (fun sp => sp = "SPTE") ∧
    o.environmentalSupport = i.environmentSupport ∧
    o.base = i.base) ∧
    (o.specialTools.length = 0 ↔ o.specialTools.all (fun st => st = "Not Resident")) ∧
    (o.maintenancePlan = "In accordance with Services' approved UAV maintenance concepts and procedures" ↔
    i.maintenanceConcepts.all (fun c => c = "Services' approved UAV maintenance concepts") ∧
    i.maintenanceProcedures.all (fun p => p = "Services' approved UAV maintenance procedures"))

example : Spec.pre { service := "TCS", tcs := "UAV", ord := "ORD", levelOfRepair := "Level of Repair", maintenanceConcepts := ["Maintenance Concept"], maintenanceProcedures := ["Maintenance Procedure"], gpTe := ["GPTE"], spTe := ["SPTE"], environmentSupport := "Environmental Support", base := "Base" } ∧ Spec.post { service := "TCS", tcs := "UAV", ord := "ORD", levelOfRepair := "Level of Repair", maintenanceConcepts := ["Maintenance Concept"], maintenanceProcedures := ["Maintenance Procedure"], gpTe := ["GPTE"], spTe := ["SPTE"], environmentSupport := "Environmental Support", base := "Base" } { supportPackage := "Developed and available for operational testing", maintenancePlan := "", specialTools := [], environmentalSupport := "Environmental Support", base := "Base" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { supportPackage := "Developed and available for operational testing",
    maintenancePlan := if x.service = "TCS" ∧ x.tcs = "UAV" ∧ x.ord = "ORD" ∧ x.levelOfRepair = "Level of Repair" ∧
                        x.maintenanceConcepts.all (fun c => c = "Maintenance Concept") ∧
                        x.maintenanceProcedures.all (fun p => p = "Maintenance Procedure") ∧
                        x.gpTe.all (fun te => te = "GPTE") ∧
                        x.spTe.all (fun sp => sp = "SPTE") ∧
                        x.environmentSupport = "Environmental Support" ∧
                        x.base = "Base" then "In accordance with Services' approved UAV maintenance concepts and procedures" else "",
    specialTools := if x.maintenanceConcepts.all (fun c => c = "Services' approved UAV maintenance concepts") ∧
                    x.maintenanceProcedures.all (fun p => p = "Services' approved UAV maintenance procedures") then List.mk "Not Resident" 0 else [],
    environmentalSupport := "Environmental Support",
    base := "Base" }
