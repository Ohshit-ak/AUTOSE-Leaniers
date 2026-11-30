import ContractForge
open ContractForge

-- 4.1/I1: Environmental Mode: This is the real-time operations that must react to varying degrees of readiness to full scale wartime operations such as crisis planning with the use of heterogeneous data types and sources, transfer capabilities, data management services.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { environmentalMode := true,
    readinessUpdated := if 0 < x.readiness then x.readiness else 0,
    crisisPlanUpdated := if x.crisisPlan ≠ "" then x.crisisPlan else "a",
    dataSourcesUpdated := if x.dataSources.Nodup then x.dataSources else List.nil,
    transferCapabilitiesUpdated := if x.transferCapabilities.Nodup then x.transferCapabilities else List.nil,
    dataManagementServicesUpdated := if x.dataManagementServices.Nodup then x.dataManagementServices else List.nil }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
