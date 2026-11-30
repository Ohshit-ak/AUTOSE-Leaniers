import ContractForge
open ContractForge

-- 3.15/S4: Exceptions shall be considered on a case by case basis. [SSS507] Each Service shall support the TCS as part of the UAV system which is organic to them. [SSS508] The TCS shall be maintained in accordance with the UAV ORD for that Service and the level of repair analysis for the hardware chosen. [SSS509] A TCS support and fielding package shall be developed and available for operational testing. [SSS510] The TCS shall be maintained in accordance with Services' approved UAV maintenance concepts and procedures. [SSS511] To the maximum extent possible, general purpose test equipment (GPTE) and common tools resident in each service shall be used to perform all corrective and preventative maintenance at all authorized levels of maintenance. [SSS512] Tools and test equipment required to maintain the TCS but not resident in each service inventory shall be identified as special tools and special purpose test equipment (SPTE), respectively, and kept to a minimum. [SSS513] The environmental support required by the TCS shall be at least the same as that required for the respective UAV System. [SSS514] Basing for the system will follow the plan for UAV units and service command echelon requirements as delineated in the ORD. [SSS515]

-- L0 spec

structure Input where
  service : String
  maintenanceConcept : String
  toolsInventory : List String
  gpteInventory : List String
  spteInventory : List String
  environmentSupport : String
  ord : String
  deriving DecidableEq, Repr

structure Output where
  supportPackage : String
  maintenancePlan : String
  toolsUsed : List String
  spteRequired : List String
  environmentMatch : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.service ≠ "" ∧ i.maintenanceConcept ≠ "" ∧
                   i.toolsInventory.Nodup ∧ i.gpteInventory.Nodup ∧
                   i.spteInventory.Nodup ∧ i.environmentSupport ≠ "" ∧
                   i.ord ≠ ""
  post := fun i o => o.supportPackage ≠ "" ∧ o.maintenancePlan ≠ "" ∧
                     (o.toolsUsed.length ≤ i.toolsInventory.length ∧
                      o.toolsUsed.all (fun t => t ∈ i.toolsInventory) ∧
                      o.spteRequired.all (fun t => t ∈ i.spteInventory) ∧
                      o.environmentMatch ↔ i.environmentSupport = i.environmentSupport) ∧
                     (o.toolsUsed.length + o.spteRequired.length ≤
                      i.toolsInventory.length + i.spteInventory.length)

example : Spec.pre { service := "Air Force", maintenanceConcept := "Regular",
                     toolsInventory := ["tool1", "tool2"], gpteInventory := ["gp1"],
                     spteInventory := ["sp1"], environmentSupport := "indoor", ord := "ORD123" } ∧
          Spec.post { service := "Air Force", maintenanceConcept := "Regular",
                      toolsInventory := ["tool1", "tool2"], gpteInventory := ["gp1"],
                      spteInventory := ["sp1"], environmentSupport := "indoor", ord := "ORD123" }
                    { supportPackage := "package1", maintenancePlan := "plan1",
                      toolsUsed := ["tool1", "tool2"], spteRequired := ["sp1"],
                      environmentMatch := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  toolsUsed : List String
  spteRequired : List String
  environmentMatch : Bool
  deriving DecidableEq, Repr

def ComputeToolsAndSPTEContract : Contract Input Mid where
  pre  := fun i => i.service ≠ "" ∧ i.maintenanceConcept ≠ "" ∧
                   i.toolsInventory.Nodup ∧ i.gpteInventory.Nodup ∧
                   i.spteInventory.Nodup ∧ i.environmentSupport ≠ "" ∧
                   i.ord ≠ ""
  post := fun i m => m.toolsUsed.length ≤ i.toolsInventory.length ∧
                     m.toolsUsed.all (fun t => t ∈ i.toolsInventory) ∧
                     m.spteRequired.all (fun t => t ∈ i.spteInventory) ∧
                     m.environmentMatch ↔ i.environmentSupport = i.environmentSupport

def GenerateSupportPackageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.supportPackage ≠ "" ∧ o.maintenancePlan ≠ "" ∧
                     o.toolsUsed.length ≤ m.toolsUsed.length ∧
                     o.toolsUsed.all (fun t => t ∈ m.toolsUsed) ∧
                     o.spteRequired.all (fun t => t ∈ m.spteRequired) ∧
                     o.environmentMatch ↔ m.environmentMatch
