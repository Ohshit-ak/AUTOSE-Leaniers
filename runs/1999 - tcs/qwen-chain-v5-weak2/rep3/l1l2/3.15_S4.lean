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
  gpte    : List String
  spte    : List String
  environment : String
  deriving DecidableEq, Repr

structure Output where
  supportPackage : String
  maintenancePlan : String
  specialTools : List String
  environmentSupport : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.service ≠ "" ∧ i.tcs ≠ "" ∧ i.ord ≠ "" ∧ i.levelOfRepair ≠ "" ∧ i.maintenanceConcepts.Nodup
  post := fun i o => 
    (o.supportPackage = "Developed and available for operational testing" ↔
      (i.gpte.Nodup ∧ i.spte.Nodup ∧ i.maintenanceConcepts.Nodup)) ∧
    (o.maintenancePlan = "Maintained in accordance with Services' approved UAV maintenance concepts and procedures" ↔
      (i.maintenanceConcepts.Nodup ∧ i.gpte.Nodup ∧ i.spte.Nodup)) ∧
    (o.specialTools.length = i.spte.length ∧ o.specialTools = i.spte) ∧
    (o.environmentSupport = i.environment ↔ i.environment ≠ "")

example : Spec.pre { service := "Air Force", tcs := "TCS123", ord := "ORD456", levelOfRepair := "Level1", 
                     maintenanceConcepts := ["ConceptA", "ConceptB"], gpte := ["GPTE1", "GPTE2"], 
                     spte := ["SPTE1", "SPTE2"], environment := "Indoor" } ∧
          Spec.post { service := "Air Force", tcs := "TCS123", ord := "ORD456", levelOfRepair := "Level1", 
                      maintenanceConcepts := ["ConceptA", "ConceptB"], gpte := ["GPTE1", "GPTE2"], 
                      spte := ["SPTE1", "SPTE2"], environment := "Indoor" }
                    { supportPackage := "Developed and available for operational testing", 
                      maintenancePlan := "Maintained in accordance with Services' approved UAV maintenance concepts and procedures", 
                      specialTools := ["SPTE1", "SPTE2"], 
                      environmentSupport := "Indoor" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { supportPackage := if (x.gpte.Nodup ∧ x.spte.Nodup ∧ x.maintenanceConcepts.Nodup) then "Developed and available for operational testing" else "Not Developed",
    maintenancePlan := if (x.maintenanceConcepts.Nodup ∧ x.gpte.Nodup ∧ x.spte.Nodup) then "Maintained in accordance with Services' approved UAV maintenance concepts and procedures" else "Not Maintained",
    specialTools := x.spte,
    environmentSupport := if x.environment ≠ "" then x.environment else "No Environment Specified" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
