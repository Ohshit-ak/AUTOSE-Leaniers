import ContractForge
open ContractForge

-- 3.2.1/S5: As an objective, the TCS shall have the capability to import as well as create and modify map display overlays for fire support coordination measures [SSS547], airspace control measures [SSS548], and threat identification measures. [SSS060] Upon completion of radar cross section analysis and characterization by the Government for each UAV type, TCS shall utilize a UAV signature versus threat lookup table (database) that identities the lethality of the threat to the UAV [SSS065], and shall provide the capability of displaying aircraft signature versus threat, before and during flight. [SSS066] The TCS shall permit dynamic mission and payload retasking during all phases of operational mission execution. [SSS067] The TCS shall allow the operator to enter as well as review mission plan parameters, including AV flight parameters, payload control parameters, data link control parameters, AV VCR control parameters (if applicable to the selected AV), and AV loiter patterns. [SSS068] The TCS shall provide the capability to enter system configuration characteristics in the mission plan, to include selected AV type, AV identification number, selected payload type, ground control authorization information, and required communications pre-set for data links, tactical communications, and C4I data dissemination. [SSS069] The TCS shall provide the system functionality necessary to upload a flight route plan and payload plan (if applicable) to the AV via the selected system data link as well as direct ground connection. [SSS070] TCS shall provide the capability for the operator to retrieve a mission plan for viewing, modification, as well as deletion at the operator's discretion [SSS071], and allow the operator to save the mission plan under a different name, for future retrieval [SSS072].

-- L0 spec

structure Input where
  missionPlanParams : String
  avFlightParams    : String
  payloadParams     : String
  dataLinkParams    : String
  vcrParams         : String
  loiterPatterns    : String
  avType            : String
  avId              : String
  payloadType       : String
  groundControlInfo : String
  commPreSet        : String
  flightRoutePlan   : String
  payloadPlan       : String
  deriving DecidableEq, Repr

structure Output where
  missionPlanParams : String
  avFlightParams    : String
  payloadParams     : String
  dataLinkParams    : String
  vcrParams         : String
  loiterPatterns    : String
  avType            : String
  avId              : String
  payloadType       : String
  groundControlInfo : String
  commPreSet        : String
  flightRoutePlan   : String
  payloadPlan       : String
  savedMissionPlan  : String
  deriving DecidableEq, Repr

-- IMPL: TCS uses a database and a user interface to manage mission plans, flight routes, and payload plans.

def Spec : Contract Input Output where
  pre  := fun i => i.missionPlanParams ≠ "" ∧
                   i.avFlightParams ≠ "" ∧
                   i.payloadParams ≠ "" ∧
                   i.dataLinkParams ≠ "" ∧
                   i.vcrParams ≠ "" ∧
                   i.loiterPatterns ≠ "" ∧
                   i.avType ≠ "" ∧
                   i.avId ≠ "" ∧
                   i.payloadType ≠ "" ∧
                   i.groundControlInfo ≠ "" ∧
                   i.commPreSet ≠ "" ∧
                   i.flightRoutePlan ≠ "" ∧
                   i.payloadPlan ≠ ""
  post := fun i o => o.missionPlanParams = i.missionPlanParams ∧
                     o.avFlightParams = i.avFlightParams ∧
                     o.payloadParams = i.payloadParams ∧
                     o.dataLinkParams = i.dataLinkParams ∧
                     o.vcrParams = i.vcrParams ∧
                     o.loiterPatterns = i.loiterPatterns ∧
                     o.avType = i.avType ∧
                     o.avId = i.avId ∧
                     o.payloadType = i.payloadType ∧
                     o.groundControlInfo = i.groundControlInfo ∧
                     o.commPreSet = i.commPreSet ∧
                     o.flightRoutePlan = i.flightRoutePlan ∧
                     o.payloadPlan = i.payloadPlan ∧
                     o.savedMissionPlan = ""

example : Spec.pre { missionPlanParams := "params1", avFlightParams := "params2", payloadParams := "params3", dataLinkParams := "params4", vcrParams := "params5", loiterPatterns := "params6", avType := "type1", avId := "id1", payloadType := "type2", groundControlInfo := "info1", commPreSet := "set1", flightRoutePlan := "route1", payloadPlan := "plan1" } ∧
          Spec.post { missionPlanParams := "params1", avFlightParams := "params2", payloadParams := "params3", dataLinkParams := "params4", vcrParams := "params5", loiterPatterns := "params6", avType := "type1", avId := "id1", payloadType := "type2", groundControlInfo := "info1", commPreSet := "set1", flightRoutePlan := "route1", payloadPlan := "plan1" }
                    { missionPlanParams := "params1", avFlightParams := "params2", payloadParams := "params3", dataLinkParams := "params4", vcrParams := "params5", loiterPatterns := "params6", avType := "type1", avId := "id1", payloadType := "type2", groundControlInfo := "info1", commPreSet := "set1", flightRoutePlan := "route1", payloadPlan := "plan1", savedMissionPlan := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { missionPlanParams := x.missionPlanParams,
    avFlightParams := x.avFlightParams,
    payloadParams := x.payloadParams,
    dataLinkParams := x.dataLinkParams,
    vcrParams := x.vcrParams,
    loiterPatterns := x.loiterPatterns,
    avType := x.avType,
    avId := x.avId,
    payloadType := x.payloadType,
    groundControlInfo := x.groundControlInfo,
    commPreSet := x.commPreSet,
    flightRoutePlan := x.flightRoutePlan,
    payloadPlan := x.payloadPlan,
    savedMissionPlan := "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
