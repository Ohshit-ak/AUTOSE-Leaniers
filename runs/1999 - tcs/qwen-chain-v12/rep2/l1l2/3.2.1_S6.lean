import ContractForge
open ContractForge

-- 3.2.1/S6: The TCS shall automatically check the validity of the intended mission plan prior to being uploaded including altitude constraints, payload constraints, data link range constraints, airspace restrictions, fuel limitations, threat constraints, data link terrain masking effects, and Loss of Link (LOL) Plan. [SSS073] The TCS shall notify the operator of all discrepancies found during the mission plan check as well as indicate successful completion of the mission plan check. [SSS074] The TCS shall provide the capability to override validation faults after the fault is acknowledged by the operator. [SSS540] The TCS shall allow the operator to set the LOL delay timer(s) during mission planning. [SSS075] The LOL delay is the time from when the AV detects an unplanned LOL to the time it initiates LOL procedures.

-- L0 spec

structure Input where
  missionPlan : String
  altitudeConstraints : List Nat
  payloadConstraints : List Nat
  dataLinkRangeConstraints : List Nat
  airspaceRestrictions : List String
  fuelLimit : Nat
  threatConstraints : List Nat
  dataLinkTerrainMasking : List Nat
  lolDelay : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  discrepancies : List String
  lolDelaySet : Bool
  overriding : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.missionPlan ≠ ""
  post := fun i o => (o.valid = true ↔
    (i.altitudeConstraints.Nodup ∧
     i.payloadConstraints.Nodup ∧
     i.dataLinkRangeConstraints.Nodup ∧
     i.airspaceRestrictions.Nodup ∧
     i.fuelLimit > 0 ∧
     i.threatConstraints.Nodup ∧
     i.dataLinkTerrainMasking.Nodup ∧
     i.lolDelay > 0)) ∧
    (o.discrepancies.length = 0 ↔
     i.altitudeConstraints.Nodup ∧
     i.payloadConstraints.Nodup ∧
     i.dataLinkRangeConstraints.Nodup ∧
     i.airspaceRestrictions.Nodup ∧
     i.fuelLimit > 0 ∧
     i.threatConstraints.Nodup ∧
     i.dataLinkTerrainMasking.Nodup ∧
     i.lolDelay > 0) ∧
    o.lolDelaySet = (i.lolDelay > 0) ∧
    o.overriding = (o.valid = true ∧ o.discrepancies.length = 0)

example : Spec.pre { missionPlan := "mission1",
                     altitudeConstraints := [1000, 2000],
                     payloadConstraints := [100, 200],
                     dataLinkRangeConstraints := [10000, 20000],
                     airspaceRestrictions := ["area1", "area2"],
                     fuelLimit := 10000,
                     threatConstraints := [10, 20],
                     dataLinkTerrainMasking := [300, 400],
                     lolDelay := 60 } ∧
          Spec.post { missionPlan := "mission1",
                      altitudeConstraints := [1000, 2000],
                      payloadConstraints := [100, 200],
                      dataLinkRangeConstraints := [10000, 20000],
                      airspaceRestrictions := ["area1", "area2"],
                      fuelLimit := 10000,
                      threatConstraints := [10, 20],
                      dataLinkTerrainMasking := [300, 400],
                      lolDelay := 60 }
                    { valid := true, discrepancies := [], lolDelaySet := true, overriding := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  valid : Bool
  discrepancies : List String
  lolDelay : Nat
  deriving DecidableEq, Repr

def ComputeMidContract : Contract Input Mid where
  pre  := fun i => i.missionPlan ≠ ""
  post := fun i m => ((m.valid = true ↔
    (i.altitudeConstraints.Nodup ∧
     i.payloadConstraints.Nodup ∧
     i.dataLinkRangeConstraints.Nodup ∧
     i.airspaceRestrictions.Nodup ∧
     i.fuelLimit > 0 ∧
     i.threatConstraints.Nodup ∧
     i.dataLinkTerrainMasking.Nodup ∧
     i.lolDelay > 0)) ∧
    (m.discrepancies.length = 0 ↔
     i.altitudeConstraints.Nodup ∧
     i.payloadConstraints.Nodup ∧
     i.dataLinkRangeConstraints.Nodup ∧
     i.airspaceRestrictions.Nodup ∧
     i.fuelLimit > 0 ∧
     i.threatConstraints.Nodup ∧
     i.dataLinkTerrainMasking.Nodup ∧
     i.lolDelay > 0)) ∧ m.lolDelay = i.lolDelay

def ComputeOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.valid = m.valid ∧ o.discrepancies = m.discrepancies ∧
                     o.lolDelaySet = (m.lolDelay > 0) ∧
                     o.overriding = (m.valid = true ∧ m.discrepancies.length = 0)



theorem po1 : Contract.Compatible ComputeMidContract ComputeOutputContract := by
  discharge_po1 [ComputeMidContract, ComputeOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeMidContract.seq ComputeOutputContract) Spec := by
  discharge_po2 [ComputeMidContract, ComputeOutputContract, Spec]

-- L2 ComputeMidContract (success=True)

def ComputeMidContractImpl (x : Input) : Mid :=
  { valid := decide ((x.altitudeConstraints.Nodup ∧
     x.payloadConstraints.Nodup ∧
     x.dataLinkRangeConstraints.Nodup ∧
     x.airspaceRestrictions.Nodup ∧
     x.fuelLimit > 0 ∧
     x.threatConstraints.Nodup ∧
     x.dataLinkTerrainMasking.Nodup ∧
     x.lolDelay > 0)),
    discrepancies := if (x.altitudeConstraints.Nodup ∧
     x.payloadConstraints.Nodup ∧
     x.dataLinkRangeConstraints.Nodup ∧
     x.airspaceRestrictions.Nodup ∧
     x.fuelLimit > 0 ∧
     x.threatConstraints.Nodup ∧
     x.dataLinkTerrainMasking.Nodup ∧
     x.lolDelay > 0) then [] else [
      "Altitude constraints are not unique",
      "Payload constraints are not unique",
      "Data link range constraints are not unique",
      "Airspace restrictions are not unique",
      "Fuel limit is not greater than 0",
      "Threat constraints are not unique",
      "Data link terrain masking is not unique",
      "Lol delay is not greater than 0"
    ],
    lolDelay := x.lolDelay }

theorem ComputeMidContractImpl_ok : ComputeMidContract.Satisfies ComputeMidContractImpl := by
  discharge_po3 [ComputeMidContract, ComputeMidContractImpl]

-- L2 ComputeOutputContract (success=True)

def ComputeOutputContractImpl (x : Mid) : Output :=
  { valid := x.valid,
    discrepancies := x.discrepancies,
    lolDelaySet := x.lolDelay > 0,
    overriding := x.valid = true ∧ x.discrepancies.length = 0 }

theorem ComputeOutputContractImpl_ok : ComputeOutputContract.Satisfies ComputeOutputContractImpl := by
  discharge_po3 [ComputeOutputContract, ComputeOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ComputeOutputContractImpl ∘ ComputeMidContractImpl) :=
  Contract.system_sound po1 po2 ComputeMidContractImpl_ok ComputeOutputContractImpl_ok
