import ContractForge
open ContractForge

-- 3.15/S4: Exceptions shall be considered on a case by case basis. [SSS507] Each Service shall support the TCS as part of the UAV system which is organic to them. [SSS508] The TCS shall be maintained in accordance with the UAV ORD for that Service and the level of repair analysis for the hardware chosen. [SSS509] A TCS support and fielding package shall be developed and available for operational testing. [SSS510] The TCS shall be maintained in accordance with Services' approved UAV maintenance concepts and procedures. [SSS511] To the maximum extent possible, general purpose test equipment (GPTE) and common tools resident in each service shall be used to perform all corrective and preventative maintenance at all authorized levels of maintenance. [SSS512] Tools and test equipment required to maintain the TCS but not resident in each service inventory shall be identified as special tools and special purpose test equipment (SPTE), respectively, and kept to a minimum. [SSS513] The environmental support required by the TCS shall be at least the same as that required for the respective UAV System. [SSS514] Basing for the system will follow the plan for UAV units and service command echelon requirements as delineated in the ORD. [SSS515]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  service : String
  tcs     : String
  ord     : String
  levelOfRepair : String
  maintenanceConcepts : List String
  gpte    : List String
  spte    : List String
  environment : String
  base     : String
  deriving DecidableEq, Repr

structure Output where
  supportPackage : String
  maintenancePlan : String
  specialTools : List String
  environmentalSupport : String
  basePlan : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.service ≠ "" ∧ i.tcs ≠ "" ∧ i.ord ≠ "" ∧ i.levelOfRepair ≠ "" ∧ i.maintenanceConcepts.Nodup
  post := fun i o => (o.supportPackage = "developed and available for operational testing" ↔
    (i.service = "Service" ∧ i.tcs = "TCS" ∧ i.ord = "UAV ORD" ∧ i.levelOfRepair = "level of repair analysis" ∧
     i.maintenanceConcepts.all (fun c => c = "approved UAV maintenance concepts and procedures")) ∧
    (o.maintenancePlan = "maintained in accordance with Services' approved UAV maintenance concepts and procedures" ↔
     i.maintenanceConcepts.all (fun c => c = "approved UAV maintenance concepts and procedures")) ∧
    (o.specialTools.length = i.spte.length ∧
     i.spte.all (fun st => o.specialTools.contains st) ∧
     o.specialTools.all (fun st => i.spte.contains st)) ∧
    (o.environmentalSupport = i.environment) ∧
    (o.basePlan = "basing for the system will follow the plan for UAV units and service command echelon requirements as delineated in the ORD" ↔
     i.base = "ORD"))

example : Spec.pre { service := "Service", tcs := "TCS", ord := "UAV ORD", levelOfRepair := "level of repair analysis",
                     maintenanceConcepts := ["approved UAV maintenance concepts and procedures"], gpte := ["GPTE1", "GPTE2"],
                     spte := ["SPTE1", "SPTE2"], environment := "same as UAV System", base := "ORD" } ∧
          Spec.post { service := "Service", tcs := "TCS", ord := "UAV ORD", levelOfRepair := "level of repair analysis",
                      maintenanceConcepts := ["approved UAV maintenance concepts and procedures"], gpte := ["GPTE1", "GPTE2"],
                      spte := ["SPTE1", "SPTE2"], environment := "same as UAV System", base := "ORD" }
                    { supportPackage := "developed and available for operational testing", maintenancePlan := "maintained in accordance with Services' approved UAV maintenance concepts and procedures",
                      specialTools := ["SPTE1", "SPTE2"], environmentalSupport := "same as UAV System", basePlan := "basing for the system will follow the plan for UAV units and service command echelon requirements as delineated in the ORD" } := by
  set_option maxRecDepth 1000 in
  unfold Spec; decide
