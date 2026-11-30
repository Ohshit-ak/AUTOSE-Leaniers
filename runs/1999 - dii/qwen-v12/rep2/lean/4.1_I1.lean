import ContractForge
open ContractForge

-- 4.1/I1: Environmental Mode: This is the real-time operations that must react to varying degrees of readiness to full scale wartime operations such as crisis planning with the use of heterogeneous data types and sources, transfer capabilities, data management services.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  readiness : Nat
  crisisPlan : String
  dataSources : List String
  transferCapabilities : List String
  dataManagementServices : List String
  deriving DecidableEq, Repr

structure Output where
  environmentalMode : Bool
  readinessUpdated : Nat
  crisisPlanUpdated : String
  dataSourcesUpdated : List String
  transferCapabilitiesUpdated : List String
  dataManagementServicesUpdated : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.readiness ∧ i.readiness ≤ 100
  post := fun i o => o.environmentalMode = true ∧
                     (o.readinessUpdated = i.readiness ↔ 0 < i.readiness) ∧
                     (o.crisisPlanUpdated = i.crisisPlan ↔ i.crisisPlan ≠ "") ∧
                     (o.dataSourcesUpdated = i.dataSources ↔ i.dataSources.Nodup) ∧
                     (o.transferCapabilitiesUpdated = i.transferCapabilities ↔ i.transferCapabilities.Nodup) ∧
                     (o.dataManagementServicesUpdated = i.dataManagementServices ↔ i.dataManagementServices.Nodup)

example : Spec.pre { readiness := 50, crisisPlan := "Plan A", dataSources := ["DS1", "DS2"], transferCapabilities := ["TC1", "TC2"], dataManagementServices := ["DMS1", "DMS2"] } ∧
          Spec.post { readiness := 50, crisisPlan := "Plan A", dataSources := ["DS1", "DS2"], transferCapabilities := ["TC1", "TC2"], dataManagementServices := ["DMS1", "DMS2"] }
                    { environmentalMode := true, readinessUpdated := 50, crisisPlanUpdated := "Plan A", dataSourcesUpdated := ["DS1", "DS2"], transferCapabilitiesUpdated := ["TC1", "TC2"], dataManagementServicesUpdated := ["DMS1", "DMS2"] } := by
  unfold Spec; decide
